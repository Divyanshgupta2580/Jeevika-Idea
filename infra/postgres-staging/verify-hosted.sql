\set ON_ERROR_STOP on
BEGIN;
SET LOCAL lock_timeout TO '4s';
SET LOCAL statement_timeout TO '20s';
SET LOCAL search_path TO jeevika_d1_rehearsal, pg_catalog, pg_temp;

DO $synthetic_target$
BEGIN
  IF current_database() <> 'neondb' OR current_schema() <> 'jeevika_d1_rehearsal'
    OR NOT EXISTS (SELECT 1 FROM d1_migrations WHERE name='0029_query_performance_indexes.sql')
    OR EXISTS (SELECT 1 FROM patients WHERE synthetic IS DISTINCT FROM 1)
    OR EXISTS (SELECT 1 FROM users WHERE email NOT LIKE '%@demo.test') THEN
    RAISE EXCEPTION 'Expected the verified synthetic migration snapshot';
  END IF;
END;
$synthetic_target$;

\i infra/postgres-staging/clinical-rules.sql
\i infra/postgres-staging/tenant-isolation.sql

CREATE ROLE jeevika_pg_rollback_probe NOLOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOBYPASSRLS;
GRANT jeevika_pg_rollback_probe TO CURRENT_USER WITH SET TRUE;
GRANT USAGE ON SCHEMA jeevika_d1_rehearsal TO jeevika_pg_rollback_probe;
GRANT SELECT ON ALL TABLES IN SCHEMA jeevika_d1_rehearsal TO jeevika_pg_rollback_probe;
GRANT INSERT ON clinics TO jeevika_pg_rollback_probe;
GRANT UPDATE ON consents, encounter_permissions, reservations, inventory_batches, refill_requests, continuity_wellness_shares TO jeevika_pg_rollback_probe;
SET LOCAL ROLE jeevika_pg_rollback_probe;

DO $checks$
DECLARE encounter_to_revoke text;
BEGIN
  IF EXISTS (SELECT 1 FROM clinics) THEN
    RAISE EXCEPTION 'Tenant data visible without a tenant';
  END IF;
  PERFORM set_config('jeevika.org_id','other-org',true);
  IF NOT EXISTS (SELECT 1 FROM users) OR EXISTS (SELECT 1 FROM continuity_dispensed_lines) THEN
    RAISE EXCEPTION 'Expected the second synthetic tenant and isolated views';
  END IF;
  PERFORM set_config('jeevika.org_id','demo',true);
  IF EXISTS (SELECT 1 FROM users WHERE org_id='other-org') THEN
    RAISE EXCEPTION 'Cross-tenant read was visible';
  END IF;
  BEGIN
    INSERT INTO clinics(org_id,id,name) VALUES ('other-org','neon-rollback-probe','Synthetic rejection probe');
    RAISE EXCEPTION 'Cross-tenant write was accepted';
  EXCEPTION WHEN insufficient_privilege THEN
    NULL;
  END;
  SELECT encounter_id INTO STRICT encounter_to_revoke FROM continuity_dispensed_lines LIMIT 1;
  UPDATE consents SET revoked_at='2029-01-01T00:00:00Z'
    WHERE org_id='demo' AND encounter_id=encounter_to_revoke AND purpose='care';
  IF EXISTS (SELECT 1 FROM continuity_dispensed_lines WHERE encounter_id=encounter_to_revoke)
    OR NOT EXISTS (SELECT 1 FROM encounters WHERE id=encounter_to_revoke) THEN
    RAISE EXCEPTION 'Consent view and historical encounter diverged';
  END IF;
  IF EXISTS (SELECT 1 FROM inventory_batches WHERE qty_units<0 OR reserved_units<0 OR reserved_units>qty_units)
    OR EXISTS (SELECT 1 FROM journals j JOIN journal_lines l ON l.org_id=j.org_id AND l.journal_id=j.id
               WHERE j.status='posted' GROUP BY j.org_id,j.id HAVING sum(l.debit_paise)<>sum(l.credit_paise)) THEN
    RAISE EXCEPTION 'Stock or journal invariants failed';
  END IF;
END;
$checks$;

SELECT json_build_object(
  'triggers',(SELECT count(*) FROM pg_trigger t JOIN pg_class c ON c.oid=t.tgrelid
    WHERE c.relnamespace='jeevika_d1_rehearsal'::regnamespace AND NOT t.tgisinternal),
  'views',(SELECT count(*) FROM pg_class WHERE relnamespace='jeevika_d1_rehearsal'::regnamespace AND relkind='v'),
  'forced_rls_tables',(SELECT count(*) FROM pg_class WHERE relnamespace='jeevika_d1_rehearsal'::regnamespace AND relkind='r' AND relforcerowsecurity),
  'tenant_isolation','pass','consent_withdrawal','pass','stock_and_journals','pass'
);
ROLLBACK;
