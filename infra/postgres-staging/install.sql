\set ON_ERROR_STOP on
\if :{?schema}
\else
\set schema jeevika_d1_rehearsal
\endif
BEGIN;
SET LOCAL lock_timeout TO '4s';
SET LOCAL statement_timeout TO '20s';
SET LOCAL search_path TO :"schema", pg_catalog, pg_temp;
SELECT pg_advisory_xact_lock(hashtextextended(current_schema() || '_schema_port', 6148119));

DO $synthetic_target$
BEGIN
  IF current_database() <> 'neondb' OR current_schema() NOT IN ('jeevika_d1_rehearsal', 'jeevika_staging_preview')
    OR NOT EXISTS (SELECT 1 FROM d1_migrations WHERE name='0029_query_performance_indexes.sql')
    OR EXISTS (SELECT 1 FROM patients WHERE synthetic IS DISTINCT FROM 1)
    OR EXISTS (SELECT 1 FROM users WHERE email NOT LIKE '%@demo.test') THEN
    RAISE EXCEPTION 'Expected the verified synthetic staging snapshot';
  END IF;
END;
$synthetic_target$;

\i infra/postgres-staging/clinical-rules.sql
\i infra/postgres-staging/tenant-isolation.sql

DO $verify_catalog$
BEGIN
  IF (SELECT count(*) FROM pg_trigger t JOIN pg_class c ON c.oid=t.tgrelid
        WHERE c.relnamespace=current_schema()::regnamespace AND NOT t.tgisinternal) <> 87
    OR (SELECT count(*) FROM pg_class WHERE relnamespace=current_schema()::regnamespace AND relkind='v') <> 3
    OR (SELECT count(*) FROM pg_class WHERE relnamespace=current_schema()::regnamespace
        AND relkind='r' AND relforcerowsecurity) <> 109 THEN
    RAISE EXCEPTION 'PostgreSQL application schema verification failed';
  END IF;
END;
$verify_catalog$;
COMMIT;
