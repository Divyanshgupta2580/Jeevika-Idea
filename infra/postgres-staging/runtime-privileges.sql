\set ON_ERROR_STOP on
BEGIN;
SET LOCAL search_path TO :"schema", pg_catalog, pg_temp;
DO $guard$
BEGIN
 IF current_database()<>'neondb'
    OR current_schema() NOT IN ('jeevika_d1_rehearsal','jeevika_staging_preview')
    OR NOT EXISTS (SELECT 1 FROM d1_migrations WHERE name='0029_query_performance_indexes.sql')
    OR current_user='jeevika_staging_runtime' THEN
   RAISE EXCEPTION 'Expected an owned synthetic staging schema';
 END IF;
END
$guard$;
SET LOCAL search_path TO pg_catalog, pg_temp;

ALTER ROLE jeevika_staging_runtime NOINHERIT NOCREATEROLE NOCREATEDB;
GRANT CONNECT ON DATABASE neondb TO jeevika_staging_runtime;
GRANT USAGE ON SCHEMA pgcrypto TO jeevika_staging_runtime;
GRANT USAGE ON SCHEMA :"schema" TO jeevika_staging_runtime;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA :"schema" TO jeevika_staging_runtime;
REVOKE INSERT, UPDATE, DELETE ON :"schema".continuity_fulfillments,
  :"schema".continuity_dispensed_lines, :"schema".continuity_remote_encounters FROM jeevika_staging_runtime;
REVOKE ALL ON :"schema".d1_migrations FROM jeevika_staging_runtime;

SET LOCAL search_path TO :"schema", pg_catalog, pg_temp;
DO $platform_privileges$
DECLARE relation text; routine regprocedure;
BEGIN
 IF to_regclass(format('%I.clinic_manager_mfa_grants',current_schema())) IS NOT NULL THEN
   REVOKE DELETE ON clinic_manager_mfa_grants FROM PUBLIC,jeevika_staging_runtime;
 END IF;
 FOREACH relation IN ARRAY ARRAY[
   'platform_organizations','platform_admin_activations','platform_activation_reissues',
   'platform_operation_keys','platform_audit_keys','platform_audit_heads','platform_audit_chain'
 ] LOOP
   IF to_regclass(format('%I.%I',current_schema(),relation)) IS NOT NULL THEN
     EXECUTE format('REVOKE ALL ON %I.%I FROM PUBLIC,jeevika_staging_runtime',current_schema(),relation);
   END IF;
 END LOOP;
 IF to_regclass(format('%I.platform_organizations',current_schema())) IS NOT NULL THEN
   GRANT SELECT,INSERT ON platform_organizations TO jeevika_staging_runtime;
   REVOKE UPDATE(grant_hash,expires_at,consumed_at) ON platform_admin_activations
     FROM PUBLIC,jeevika_staging_runtime;
   GRANT SELECT,UPDATE(consumed_at) ON platform_admin_activations TO jeevika_staging_runtime;
 END IF;
 IF to_regclass(format('%I.platform_activation_reissues',current_schema())) IS NOT NULL THEN
   GRANT SELECT,INSERT ON platform_activation_reissues TO jeevika_staging_runtime;
 END IF;
 FOR routine IN
   SELECT p.oid::regprocedure FROM pg_proc p WHERE p.pronamespace=current_schema()::regnamespace
   AND p.prokind='f' AND starts_with(p.proname,'platform_')
 LOOP
   EXECUTE format('REVOKE ALL ON FUNCTION %s FROM PUBLIC,jeevika_staging_runtime',routine);
 END LOOP;
 IF to_regprocedure(format('%I.platform_verify_audit(text)',current_schema())) IS NOT NULL THEN
   GRANT EXECUTE ON FUNCTION platform_verify_audit(text) TO jeevika_staging_runtime;
 END IF;
END
$platform_privileges$;
GRANT USAGE ON SEQUENCE :"schema".operational_notifications_sequence_seq TO jeevika_staging_runtime;
COMMIT;
