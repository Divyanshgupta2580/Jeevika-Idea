\set ON_ERROR_STOP on
BEGIN;
SET LOCAL search_path TO pg_catalog, pg_temp;

ALTER ROLE jeevika_staging_runtime NOINHERIT NOCREATEROLE NOCREATEDB;
GRANT CONNECT ON DATABASE neondb TO jeevika_staging_runtime;
GRANT USAGE ON SCHEMA pgcrypto TO jeevika_staging_runtime;
GRANT USAGE ON SCHEMA :"schema" TO jeevika_staging_runtime;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA :"schema" TO jeevika_staging_runtime;
REVOKE INSERT, UPDATE, DELETE ON :"schema".continuity_fulfillments,
  :"schema".continuity_dispensed_lines, :"schema".continuity_remote_encounters FROM jeevika_staging_runtime;
REVOKE ALL ON :"schema".d1_migrations FROM jeevika_staging_runtime;
GRANT USAGE ON SEQUENCE :"schema".operational_notifications_sequence_seq TO jeevika_staging_runtime;
COMMIT;
