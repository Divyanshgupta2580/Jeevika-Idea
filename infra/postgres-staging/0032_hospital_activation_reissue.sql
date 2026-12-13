\set ON_ERROR_STOP on
BEGIN;
SET LOCAL lock_timeout TO '4s';
SET LOCAL statement_timeout TO '30s';
SET LOCAL search_path TO :"schema", pg_catalog, pg_temp;
DO $guard$
BEGIN
 IF current_database() <> 'neondb'
    OR current_schema() NOT IN ('jeevika_d1_rehearsal','jeevika_staging_preview')
    OR NOT EXISTS (SELECT 1 FROM d1_migrations WHERE name='0031_platform_operations.sql')
    OR current_user='jeevika_staging_runtime' THEN
   RAISE EXCEPTION 'Expected an owned synthetic staging schema';
 END IF;
END
$guard$;
SELECT pg_advisory_xact_lock(hashtextextended(current_schema() || '_schema_port',6148119));
SELECT EXISTS (SELECT 1 FROM d1_migrations WHERE name='0032_hospital_activation_reissue.sql') AS platform_reissue_installed \gset
\if :platform_reissue_installed
\else

CREATE TABLE IF NOT EXISTS platform_activation_reissues (
 org_id text NOT NULL, id text NOT NULL, slug text NOT NULL, created_by text NOT NULL,
 created_at text NOT NULL, expires_at text NOT NULL, previous_expired boolean NOT NULL,
 session_hash text CHECK(session_hash IS NULL), request_email text CHECK(request_email IS NULL),
 replacement_hash text CHECK(replacement_hash IS NULL),
 PRIMARY KEY(org_id,id),
 FOREIGN KEY(org_id,slug) REFERENCES platform_organizations(org_id,slug),
 FOREIGN KEY(org_id,created_by) REFERENCES users(org_id,id)
);
ALTER TABLE platform_activation_reissues ENABLE ROW LEVEL SECURITY;
ALTER TABLE platform_activation_reissues FORCE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS tenant_scope ON platform_activation_reissues;
CREATE POLICY tenant_scope ON platform_activation_reissues
 USING (org_id=nullif(current_setting('jeevika.org_id',true),''))
 WITH CHECK (org_id=nullif(current_setting('jeevika.org_id',true),''));

CREATE OR REPLACE FUNCTION platform_rotate_activation() RETURNS trigger
LANGUAGE plpgsql SECURITY DEFINER SET search_path FROM CURRENT AS $rotate$
DECLARE prior_expiry text; issued_at text;
BEGIN
 IF NEW.org_id IS DISTINCT FROM current_setting('jeevika.org_id',true)
    OR NEW.slug=NEW.org_id OR NEW.replacement_hash IS NULL OR NEW.replacement_hash !~ '^[a-f0-9]{64}$'
    OR NOT EXISTS (SELECT 1 FROM sessions s JOIN users u ON u.org_id=s.org_id AND u.id=s.user_id
      WHERE s.org_id=NEW.org_id AND s.token_hash=NEW.session_hash AND s.user_id=NEW.created_by
        AND u.role='HOSPITAL_ADMIN' AND s.expires_at::timestamptz>now() AND s.step_up_until::timestamptz>now()
        AND (s.amr_json::jsonb ? 'totp' OR (s.amr_json::jsonb ? 'passkey' AND s.amr_json::jsonb ? 'uv'))) THEN
   RAISE EXCEPTION 'Activation reissue denied' USING ERRCODE='42501';
 END IF;
 IF NOT EXISTS (SELECT 1 FROM platform_organizations p
      WHERE p.org_id=NEW.org_id AND p.slug=NEW.slug AND p.admin_email=NEW.request_email) THEN
   RAISE EXCEPTION 'Organization unavailable' USING ERRCODE='P0002';
 END IF;
 -- Activation and other writes already take this advisory lock for the target tenant.
 IF NOT pg_try_advisory_xact_lock(hashtextextended(NEW.slug,6148119)) THEN
   RAISE EXCEPTION 'Activation is busy' USING ERRCODE='55P03';
 END IF;
 PERFORM set_config('jeevika.org_id',NEW.slug,true);
 SELECT g.expires_at INTO prior_expiry FROM platform_admin_activations g
 JOIN users u ON u.org_id=g.org_id AND u.id=g.user_id
 WHERE g.org_id=NEW.slug AND g.user_id='initial-admin' AND g.consumed_at IS NULL
   AND u.role='HOSPITAL_ADMIN' AND u.email=NEW.request_email
   AND NOT EXISTS (SELECT 1 FROM staff_mfa_factors f WHERE f.org_id=u.org_id AND f.user_id=u.id)
 FOR UPDATE OF g;
 IF NOT FOUND THEN RAISE EXCEPTION 'ACTIVATION_UNAVAILABLE' USING ERRCODE='23514'; END IF;
 issued_at := to_char(now() AT TIME ZONE 'UTC','YYYY-MM-DD"T"HH24:MI:SS.MS"Z"');
 NEW.created_at := issued_at;
 NEW.expires_at := to_char((now()+interval '10 minutes') AT TIME ZONE 'UTC','YYYY-MM-DD"T"HH24:MI:SS.MS"Z"');
 NEW.previous_expired := prior_expiry<=issued_at;
 UPDATE platform_admin_activations SET grant_hash=NEW.replacement_hash,expires_at=NEW.expires_at
 WHERE org_id=NEW.slug AND user_id='initial-admin';
 PERFORM set_config('jeevika.org_id',NEW.org_id,true);
 NEW.session_hash := NULL; NEW.request_email := NULL; NEW.replacement_hash := NULL;
 RETURN NEW;
END
$rotate$;

DROP TRIGGER IF EXISTS platform_activation_rotate ON platform_activation_reissues;
CREATE TRIGGER platform_activation_rotate BEFORE INSERT ON platform_activation_reissues
 FOR EACH ROW EXECUTE FUNCTION platform_rotate_activation();
DROP TRIGGER IF EXISTS platform_audit_activation_reissue ON platform_activation_reissues;
CREATE TRIGGER platform_audit_activation_reissue AFTER INSERT ON platform_activation_reissues
 FOR EACH ROW EXECUTE FUNCTION platform_sign_audit();

CREATE OR REPLACE FUNCTION platform_verify_audit(tenant text) RETURNS jsonb
LANGUAGE plpgsql SECURITY DEFINER STABLE SET search_path FROM CURRENT AS $verify$
DECLARE total bigint; expected bigint; expected_mac text; k bytea;
    valid boolean; legacy bigint;
BEGIN
 IF tenant IS DISTINCT FROM current_setting('jeevika.org_id',true) THEN
   RAISE EXCEPTION 'Audit tenant mismatch';
 END IF;
 SELECT last_position,last_mac INTO expected,expected_mac FROM platform_audit_heads WHERE org_id=tenant;
 IF expected>10000 THEN RAISE EXCEPTION 'Audit verification batch limit'; END IF;
 SELECT signing_key INTO STRICT k FROM platform_audit_keys WHERE singleton;
 WITH ordered AS (
   SELECT c.*,row_number() OVER(ORDER BY position) AS ordinal,
     lag(mac,1,'') OVER(ORDER BY position) AS prior
   FROM platform_audit_chain c WHERE org_id=tenant
 ), checked AS (
   SELECT o.*,CASE o.kind WHEN 'activity' THEN to_jsonb(a)
    WHEN 'command_stock_transfers' THEN to_jsonb(t) WHEN 'platform_organizations' THEN to_jsonb(p)
    WHEN 'platform_activation_reissues' THEN to_jsonb(r) END AS source
   FROM ordered o
   LEFT JOIN activity a ON o.kind='activity' AND a.org_id=o.org_id AND a.id=o.source_id
   LEFT JOIN command_stock_transfers t ON o.kind='command_stock_transfers' AND t.org_id=o.org_id AND t.id=o.source_id
   LEFT JOIN platform_organizations p ON o.kind='platform_organizations' AND p.org_id=o.org_id AND p.slug=o.source_id
   LEFT JOIN platform_activation_reissues r ON o.kind='platform_activation_reissues' AND r.org_id=o.org_id AND r.id=o.source_id
 )
 SELECT count(*),coalesce(bool_and(position=ordinal AND previous_mac=prior AND source IS NOT DISTINCT FROM payload
     AND (position<>expected OR mac=expected_mac)
     AND mac=encode(pgcrypto.hmac(convert_to(jsonb_build_array(org_id,position,kind,source_id,payload,previous_mac)::text,'UTF8'),k,'sha256'),'hex')),true)
 INTO total,valid FROM checked;
 SELECT count(*) INTO legacy FROM (
   SELECT 'activity' kind,id FROM activity WHERE org_id=tenant
   UNION ALL SELECT 'command_stock_transfers',id FROM command_stock_transfers WHERE org_id=tenant
   UNION ALL SELECT 'platform_organizations',slug FROM platform_organizations WHERE org_id=tenant
   UNION ALL SELECT 'platform_activation_reissues',id FROM platform_activation_reissues WHERE org_id=tenant
 ) s WHERE NOT EXISTS(SELECT 1 FROM platform_audit_chain c WHERE c.org_id=tenant AND c.kind=s.kind AND c.source_id=s.id);
 RETURN jsonb_build_object('verified',total>0 AND valid AND total=coalesce(expected,0),
   'signedRecords',total,'unsignedRecords',legacy,'algorithm','HMAC-SHA-256');
END
$verify$;

REVOKE ALL ON platform_activation_reissues FROM PUBLIC,jeevika_staging_runtime;
GRANT SELECT,INSERT ON platform_activation_reissues TO jeevika_staging_runtime;
REVOKE UPDATE ON platform_admin_activations FROM jeevika_staging_runtime;
GRANT UPDATE(consumed_at) ON platform_admin_activations TO jeevika_staging_runtime;
REVOKE ALL ON FUNCTION platform_rotate_activation(),platform_verify_audit(text) FROM PUBLIC,jeevika_staging_runtime;
GRANT EXECUTE ON FUNCTION platform_verify_audit(text) TO jeevika_staging_runtime;
INSERT INTO d1_migrations(name) VALUES('0032_hospital_activation_reissue.sql') ON CONFLICT(name) DO NOTHING;
\endif
COMMIT;
