\set ON_ERROR_STOP on
BEGIN;
SET LOCAL lock_timeout TO '4s';
SET LOCAL statement_timeout TO '20s';
SET LOCAL search_path TO :"schema", pg_catalog, pg_temp;
SELECT pg_advisory_xact_lock(hashtextextended(current_schema() || '_schema_port', 6148119));

DO $target$
BEGIN
  IF current_database() <> 'neondb'
    OR current_schema() NOT IN ('jeevika_d1_rehearsal', 'jeevika_staging_preview')
    OR NOT EXISTS (SELECT 1 FROM d1_migrations WHERE name='0029_query_performance_indexes.sql')
    OR NOT EXISTS (SELECT 1 FROM pg_class WHERE relname='staff_clinic_roles'
         AND relnamespace=current_schema()::regnamespace AND relforcerowsecurity)
    OR current_user='jeevika_staging_runtime' THEN
    RAISE EXCEPTION 'Expected a synthetic staging schema with migration 0029';
  END IF;
END;
$target$;

\i backend/migrations/0030_clinic_manager_mfa_enrollment.sql

ALTER TABLE clinic_manager_mfa_grants ENABLE ROW LEVEL SECURITY;
ALTER TABLE clinic_manager_mfa_grants FORCE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS tenant_scope ON clinic_manager_mfa_grants;
CREATE POLICY tenant_scope ON clinic_manager_mfa_grants
  USING (org_id=nullif(current_setting('jeevika.org_id', true), ''))
  WITH CHECK (org_id=nullif(current_setting('jeevika.org_id', true), ''));
REVOKE ALL ON clinic_manager_mfa_grants FROM PUBLIC;
REVOKE ALL ON clinic_manager_mfa_grants FROM jeevika_staging_runtime;
GRANT SELECT, INSERT, UPDATE ON clinic_manager_mfa_grants TO jeevika_staging_runtime;

INSERT INTO d1_migrations(name) VALUES ('0030_clinic_manager_mfa_enrollment.sql')
  ON CONFLICT(name) DO NOTHING;
COMMIT;
