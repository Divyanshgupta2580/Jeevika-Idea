\set ON_ERROR_STOP on
BEGIN;
SET LOCAL lock_timeout = '4s';
SET LOCAL statement_timeout = '30s';
SET LOCAL search_path TO :"schema", pg_catalog, pg_temp;
DO $guard$
BEGIN
 IF current_database()<>'neondb'
    OR current_schema() NOT IN ('jeevika_d1_rehearsal','jeevika_staging_preview')
    OR NOT EXISTS (SELECT 1 FROM d1_migrations WHERE name='0032_hospital_activation_reissue.sql')
    OR current_user='jeevika_staging_runtime' THEN
   RAISE EXCEPTION 'Expected an owned synthetic staging schema with migration 0032';
 END IF;
END
$guard$;
SELECT pg_advisory_xact_lock(hashtextextended(current_schema() || '_schema_port',6148119));

SELECT EXISTS (SELECT 1 FROM d1_migrations WHERE name='0033_platform_operation_authorization.sql') AS platform_authorization_installed \gset
\if :platform_authorization_installed
\else
\getenv platform_operation_key JEEVIKA_PLATFORM_OPERATION_KEY
\if :{?platform_operation_key}
\else
\set platform_operation_key ''
\endif
SELECT :'platform_operation_key' ~ '^[a-f0-9]{64}$' AS platform_key_valid \gset
\if :platform_key_valid
\else
DO $$ BEGIN RAISE EXCEPTION 'A valid staging platform operation key is required'; END $$;
\endif

CREATE TABLE platform_operation_keys (
 singleton boolean PRIMARY KEY CHECK (singleton),
 signing_key bytea NOT NULL CHECK (octet_length(signing_key)=32)
);
REVOKE ALL ON platform_operation_keys FROM PUBLIC,jeevika_staging_runtime;
INSERT INTO platform_operation_keys VALUES (true,decode(:'platform_operation_key','hex'));
\unset platform_operation_key

-- Runs before the existing operation trigger. Restore its expected session
-- digest and leave the serialized audit row unchanged across the migration.
CREATE FUNCTION platform_authorize_sensitive_write() RETURNS trigger
LANGUAGE plpgsql SECURITY DEFINER SET search_path FROM CURRENT AS $authenticate$
DECLARE fields text[]; session_digest text; supplied bytea; expected bytea; k bytea;
BEGIN
 IF NEW.org_id IS DISTINCT FROM current_setting('jeevika.org_id',true)
    OR NEW.session_hash IS NULL OR NEW.session_hash !~ '^[a-f0-9]{64}\.[a-f0-9]{64}$'
    OR NEW.created_at IS NULL OR NEW.created_at::timestamptz NOT BETWEEN
       clock_timestamp()-interval '90 seconds' AND clock_timestamp()+interval '5 seconds' THEN
   RAISE EXCEPTION 'Platform authorization denied' USING ERRCODE='42501';
 END IF;
 session_digest := split_part(NEW.session_hash,'.',1);
 supplied := decode(split_part(NEW.session_hash,'.',2),'hex');
 CASE TG_TABLE_NAME
   WHEN 'platform_organizations' THEN
     fields := ARRAY['platform-provision-v1',NEW.org_id,NEW.slug,NEW.name,NEW.admin_email,
       NEW.admin_name,NEW.created_by,NEW.created_at,session_digest,NEW.initial_salt,NEW.initial_hash,NEW.activation_hash];
   WHEN 'platform_activation_reissues' THEN
     fields := ARRAY['platform-reissue-v1',NEW.org_id,NEW.id,NEW.slug,NEW.created_by,
       session_digest,NEW.request_email,NEW.replacement_hash,NEW.created_at];
   ELSE RAISE EXCEPTION 'Platform authorization denied' USING ERRCODE='42501';
 END CASE;
 SELECT signing_key INTO STRICT k FROM platform_operation_keys WHERE singleton;
 expected := pgcrypto.hmac(convert_to(array_to_json(fields)::text,'UTF8'),k,'sha256');
 IF pgcrypto.hmac(supplied,k,'sha256') <> pgcrypto.hmac(expected,k,'sha256') THEN
   RAISE EXCEPTION 'Platform authorization denied' USING ERRCODE='42501';
 END IF;
 NEW.session_hash := session_digest;
 RETURN NEW;
END
$authenticate$;
CREATE TRIGGER platform_00_authorize BEFORE INSERT ON platform_organizations
 FOR EACH ROW EXECUTE FUNCTION platform_authorize_sensitive_write();
CREATE TRIGGER platform_00_authorize BEFORE INSERT ON platform_activation_reissues
 FOR EACH ROW EXECUTE FUNCTION platform_authorize_sensitive_write();

CREATE FUNCTION platform_assert_activation_complete() RETURNS trigger
LANGUAGE plpgsql SECURITY INVOKER SET search_path FROM CURRENT AS $complete$
BEGIN
 IF OLD.consumed_at IS NOT NULL OR NEW.consumed_at IS NULL
    OR NOT EXISTS (SELECT 1 FROM staff_mfa_factors f
        WHERE f.org_id=NEW.org_id AND f.user_id=NEW.user_id AND f.verified=1) THEN
   RAISE EXCEPTION 'PLATFORM_ACTIVATION_INCOMPLETE' USING ERRCODE='23514';
 END IF;
 RETURN NULL;
END
$complete$;
CREATE CONSTRAINT TRIGGER platform_activation_complete AFTER UPDATE ON platform_admin_activations
 DEFERRABLE INITIALLY DEFERRED FOR EACH ROW
 WHEN (OLD.consumed_at IS DISTINCT FROM NEW.consumed_at)
 EXECUTE FUNCTION platform_assert_activation_complete();

REVOKE ALL ON FUNCTION platform_authorize_sensitive_write(),platform_assert_activation_complete()
 FROM PUBLIC,jeevika_staging_runtime;
INSERT INTO d1_migrations(name) VALUES('0033_platform_operation_authorization.sql');
\endif
COMMIT;
