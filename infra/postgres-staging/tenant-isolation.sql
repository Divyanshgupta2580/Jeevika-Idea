-- Apply as the migration owner after loading the synthetic snapshot.
-- The runtime role must be a non-owner without BYPASSRLS. Set jeevika.org_id
-- from the application's verified tenant context inside each transaction.
DO $tenant_policies$
DECLARE
  application_schema name := current_schema();
  tenant_table name;
BEGIN
  IF application_schema IS NULL OR application_schema IN ('public', 'pg_catalog') THEN
    RAISE EXCEPTION 'An isolated application schema must be first on search_path';
  END IF;

  EXECUTE format('REVOKE ALL ON SCHEMA %I FROM PUBLIC', application_schema);
  FOR tenant_table IN
    SELECT c.relname FROM pg_catalog.pg_class c
    JOIN pg_catalog.pg_namespace n ON n.oid = c.relnamespace
    JOIN pg_catalog.pg_attribute a ON a.attrelid = c.oid
    WHERE n.nspname = application_schema AND c.relkind IN ('r', 'p')
      AND a.attname = 'org_id' AND a.attnum > 0 AND NOT a.attisdropped
    ORDER BY c.relname
  LOOP
    EXECUTE format('ALTER TABLE %I.%I ENABLE ROW LEVEL SECURITY', application_schema, tenant_table);
    EXECUTE format('ALTER TABLE %I.%I FORCE ROW LEVEL SECURITY', application_schema, tenant_table);
    EXECUTE format($policy$
      CREATE POLICY tenant_scope ON %I.%I
        USING (org_id = nullif(current_setting('jeevika.org_id', true), ''))
        WITH CHECK (org_id = nullif(current_setting('jeevika.org_id', true), ''))
      $policy$, application_schema, tenant_table);
  END LOOP;
END;
$tenant_policies$;
