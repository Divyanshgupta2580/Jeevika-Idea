\set ON_ERROR_STOP on
BEGIN;
SET LOCAL lock_timeout = '4s';
SET LOCAL statement_timeout = '30s';
SET LOCAL search_path TO :"schema", pg_catalog, pg_temp;
DO $guard$
BEGIN
 IF current_database() <> 'neondb'
    OR current_schema() NOT IN ('jeevika_d1_rehearsal','jeevika_staging_preview')
    OR NOT EXISTS (SELECT 1 FROM d1_migrations WHERE name='0030_clinic_manager_mfa_enrollment.sql')
    OR current_user = 'jeevika_staging_runtime' THEN
   RAISE EXCEPTION 'Expected an owned synthetic staging schema';
 END IF;
END
$guard$;
SELECT pg_advisory_xact_lock(hashtextextended(current_schema() || '_schema_port',6148119));
SELECT EXISTS (SELECT 1 FROM d1_migrations WHERE name='0031_platform_operations.sql') AS platform_baseline_installed \gset
\if :platform_baseline_installed
\else

CREATE TABLE IF NOT EXISTS platform_organizations (
 org_id text NOT NULL, slug text NOT NULL, name text NOT NULL, admin_email text NOT NULL,
 admin_name text NOT NULL, created_by text NOT NULL, created_at text NOT NULL,
 session_hash text CHECK (session_hash IS NULL),
 initial_salt text CHECK (initial_salt IS NULL),
 initial_hash text CHECK (initial_hash IS NULL),
 activation_hash text CHECK (activation_hash IS NULL),
 PRIMARY KEY(org_id,slug), FOREIGN KEY(org_id,created_by) REFERENCES users(org_id,id)
);
CREATE TABLE IF NOT EXISTS platform_admin_activations (
 org_id text PRIMARY KEY, user_id text NOT NULL, grant_hash text NOT NULL,
 expires_at text NOT NULL, consumed_at text,
 FOREIGN KEY(org_id,user_id) REFERENCES users(org_id,id)
);
CREATE TABLE IF NOT EXISTS platform_audit_keys (
 singleton boolean PRIMARY KEY CHECK (singleton), signing_key bytea NOT NULL
);
INSERT INTO platform_audit_keys VALUES (true,pgcrypto.gen_random_bytes(32)) ON CONFLICT DO NOTHING;
CREATE TABLE IF NOT EXISTS platform_audit_heads (
 org_id text PRIMARY KEY, last_position bigint NOT NULL, last_mac text NOT NULL
);
CREATE TABLE IF NOT EXISTS platform_audit_chain (
 org_id text NOT NULL, position bigint NOT NULL, kind text NOT NULL, source_id text NOT NULL,
 payload jsonb NOT NULL, previous_mac text NOT NULL, mac text NOT NULL,
 PRIMARY KEY(org_id,position), UNIQUE(org_id,kind,source_id)
);
DO $policies$
DECLARE t text;
BEGIN
 FOREACH t IN ARRAY ARRAY['platform_organizations','platform_admin_activations','platform_audit_heads','platform_audit_chain'] LOOP
   EXECUTE format('ALTER TABLE %I ENABLE ROW LEVEL SECURITY',t);
   EXECUTE format('ALTER TABLE %I FORCE ROW LEVEL SECURITY',t);
   EXECUTE format('DROP POLICY IF EXISTS tenant_scope ON %I',t);
   EXECUTE format('CREATE POLICY tenant_scope ON %I USING (org_id=nullif(current_setting(''jeevika.org_id'',true),'''')) WITH CHECK (org_id=nullif(current_setting(''jeevika.org_id'',true),''''))',t);
 END LOOP;
END
$policies$;

CREATE OR REPLACE FUNCTION platform_sign_audit() RETURNS trigger
LANGUAGE plpgsql SECURITY DEFINER SET search_path FROM CURRENT AS $sign$
DECLARE h platform_audit_heads%ROWTYPE; payload jsonb := to_jsonb(NEW);
 event_id text := COALESCE(payload->>'id',payload->>'slug');
 signature text; k bytea;
BEGIN
 IF NEW.org_id IS DISTINCT FROM current_setting('jeevika.org_id',true) THEN
   RAISE EXCEPTION 'Audit tenant mismatch';
 END IF;
 INSERT INTO platform_audit_heads VALUES(NEW.org_id,0,'') ON CONFLICT DO NOTHING;
 SELECT * INTO STRICT h FROM platform_audit_heads WHERE org_id=NEW.org_id FOR UPDATE;
 SELECT signing_key INTO STRICT k FROM platform_audit_keys WHERE singleton;
 signature := encode(pgcrypto.hmac(convert_to(jsonb_build_array(NEW.org_id,h.last_position+1,TG_TABLE_NAME,event_id,payload,h.last_mac)::text,'UTF8'),k,'sha256'),'hex');
 INSERT INTO platform_audit_chain VALUES(NEW.org_id,h.last_position+1,TG_TABLE_NAME,event_id,payload,h.last_mac,signature);
 UPDATE platform_audit_heads SET last_position=h.last_position+1,last_mac=signature WHERE org_id=NEW.org_id;
 RETURN NEW;
END
$sign$;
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
    WHEN 'command_stock_transfers' THEN to_jsonb(t) WHEN 'platform_organizations' THEN to_jsonb(p) END AS source
   FROM ordered o
   LEFT JOIN activity a ON o.kind='activity' AND a.org_id=o.org_id AND a.id=o.source_id
   LEFT JOIN command_stock_transfers t ON o.kind='command_stock_transfers' AND t.org_id=o.org_id AND t.id=o.source_id
   LEFT JOIN platform_organizations p ON o.kind='platform_organizations' AND p.org_id=o.org_id AND p.slug=o.source_id
 )
 SELECT count(*),coalesce(bool_and(position=ordinal AND previous_mac=prior AND source IS NOT DISTINCT FROM payload
     AND (position<>expected OR mac=expected_mac)
     AND mac=encode(pgcrypto.hmac(convert_to(jsonb_build_array(org_id,position,kind,source_id,payload,previous_mac)::text,'UTF8'),k,'sha256'),'hex')),true)
 INTO total,valid FROM checked;
 SELECT count(*) INTO legacy FROM (
   SELECT 'activity' kind,id FROM activity WHERE org_id=tenant
   UNION ALL SELECT 'command_stock_transfers',id FROM command_stock_transfers WHERE org_id=tenant
   UNION ALL SELECT 'platform_organizations',slug FROM platform_organizations WHERE org_id=tenant
 ) s WHERE NOT EXISTS(SELECT 1 FROM platform_audit_chain c WHERE c.org_id=tenant AND c.kind=s.kind AND c.source_id=s.id);
 RETURN jsonb_build_object('verified',total>0 AND valid AND total=coalesce(expected,0),
   'signedRecords',total,'unsignedRecords',legacy,'algorithm','HMAC-SHA-256');
END
$verify$;

CREATE OR REPLACE FUNCTION platform_provision_org() RETURNS trigger
LANGUAGE plpgsql SECURITY DEFINER SET search_path FROM CURRENT AS $provision$
DECLARE activation_expiry text;
BEGIN
 IF NEW.org_id IS DISTINCT FROM current_setting('jeevika.org_id',true)
    OR NEW.slug !~ '^[a-z0-9]+(-[a-z0-9]+)*$' OR length(NEW.slug) NOT BETWEEN 3 AND 60
    OR NEW.admin_email NOT LIKE '%@demo.test' OR NEW.initial_hash IS NULL
    OR NEW.initial_salt IS NULL OR NEW.activation_hash IS NULL
    OR NOT EXISTS (SELECT 1 FROM sessions s JOIN users u ON u.org_id=s.org_id AND u.id=s.user_id
      WHERE s.org_id=NEW.org_id AND s.token_hash=NEW.session_hash AND s.user_id=NEW.created_by
        AND u.role='HOSPITAL_ADMIN' AND s.expires_at::timestamptz>now() AND s.step_up_until::timestamptz>now()
        AND (s.amr_json::jsonb ? 'totp' OR (s.amr_json::jsonb ? 'passkey' AND s.amr_json::jsonb ? 'uv'))) THEN
   RAISE EXCEPTION 'Provisioning denied' USING ERRCODE='42501';
 END IF;
 IF NEW.org_id=NEW.slug OR NOT pg_try_advisory_xact_lock(hashtextextended(NEW.slug,6148119)) THEN
   RAISE EXCEPTION 'Organization unavailable' USING ERRCODE='23505';
 END IF;
 PERFORM set_config('jeevika.org_id',NEW.slug,true);
 IF EXISTS(SELECT 1 FROM clinics WHERE org_id=NEW.slug)
    OR EXISTS(SELECT 1 FROM users WHERE org_id=NEW.slug)
    OR EXISTS(SELECT 1 FROM command_organizations WHERE org_id=NEW.slug) THEN
   RAISE EXCEPTION 'Organization unavailable' USING ERRCODE='23505';
 END IF;
 INSERT INTO clinics(org_id,id,name) VALUES(NEW.slug,'hq',NEW.name);
 INSERT INTO users(org_id,id,clinic_id,email,role,password_salt,password_hash)
   VALUES(NEW.slug,'initial-admin','hq',NEW.admin_email,'HOSPITAL_ADMIN',NEW.initial_salt,NEW.initial_hash);
 INSERT INTO command_organizations(org_id,name,slug,admin_email,branding_color,created_at,created_by)
   VALUES(NEW.slug,NEW.name,NEW.slug,NEW.admin_email,'#047C61',NEW.created_at,'initial-admin');
 activation_expiry := to_char((now()+interval '10 minutes') AT TIME ZONE 'UTC','YYYY-MM-DD"T"HH24:MI:SS.MS"Z"');
 INSERT INTO platform_admin_activations(org_id,user_id,grant_hash,expires_at)
   VALUES(NEW.slug,'initial-admin',NEW.activation_hash,activation_expiry);
 PERFORM set_config('jeevika.org_id',NEW.org_id,true);
 NEW.session_hash := NULL; NEW.initial_salt := NULL; NEW.initial_hash := NULL; NEW.activation_hash := NULL;
 RETURN NEW;
END
$provision$;

DROP TRIGGER IF EXISTS platform_bootstrap ON platform_organizations;
CREATE TRIGGER platform_bootstrap BEFORE INSERT ON platform_organizations FOR EACH ROW EXECUTE FUNCTION platform_provision_org();
DROP TRIGGER IF EXISTS platform_audit_org ON platform_organizations;
CREATE TRIGGER platform_audit_org AFTER INSERT ON platform_organizations FOR EACH ROW EXECUTE FUNCTION platform_sign_audit();
DROP TRIGGER IF EXISTS platform_audit_activity ON activity;
CREATE TRIGGER platform_audit_activity AFTER INSERT ON activity FOR EACH ROW EXECUTE FUNCTION platform_sign_audit();
DROP TRIGGER IF EXISTS platform_audit_transfer ON command_stock_transfers;
CREATE TRIGGER platform_audit_transfer AFTER INSERT ON command_stock_transfers FOR EACH ROW EXECUTE FUNCTION platform_sign_audit();

REVOKE ALL ON platform_organizations,platform_admin_activations,platform_audit_keys,platform_audit_chain,platform_audit_heads FROM PUBLIC,jeevika_staging_runtime;
GRANT SELECT,INSERT ON platform_organizations TO jeevika_staging_runtime;
GRANT SELECT,UPDATE ON platform_admin_activations TO jeevika_staging_runtime;
REVOKE ALL ON FUNCTION platform_provision_org(),platform_sign_audit(),platform_verify_audit(text) FROM PUBLIC,jeevika_staging_runtime;
GRANT EXECUTE ON FUNCTION platform_verify_audit(text) TO jeevika_staging_runtime;
INSERT INTO d1_migrations(name) VALUES('0031_platform_operations.sql') ON CONFLICT(name) DO NOTHING;
\endif
COMMIT;
