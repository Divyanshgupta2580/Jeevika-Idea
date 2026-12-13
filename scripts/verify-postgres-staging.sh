#!/usr/bin/env bash
set -euo pipefail
umask 077
export LC_ALL=en_US.UTF-8

snapshot=${1:?Provide the verified synthetic SQLite snapshot path}
worker_bundle=${2:-}
database=jeevika_pg_smoke
if [[ "$snapshot" == --platform-mfa ]]; then
  database=neondb
fi
cluster=$(mktemp -d /tmp/jeevika-staging-pg.XXXXXX)
cleanup() {
  if [[ -f "$cluster/data/postmaster.pid" ]]; then
    pg_ctl -D "$cluster/data" -m fast -w stop >/dev/null
  fi
  rm -rf -- "$cluster"
}
trap cleanup EXIT

initdb -D "$cluster/data" --auth-local=trust --auth-host=reject --no-locale -E UTF8 >/dev/null
listen="-h ''"
port=5432
if [[ -n "$worker_bundle" ]]; then
  port=$(python3 -c 'import socket; s=socket.socket(); s.bind(("127.0.0.1",0)); print(s.getsockname()[1]); s.close()')
  listen="-h 127.0.0.1"
  cat > "$cluster/data/pg_hba.conf" <<'PG_HBA'
local all all trust
host jeevika_pg_smoke jeevika_smoke_app 127.0.0.1/32 scram-sha-256
host all all 127.0.0.1/32 reject
PG_HBA
fi
pg_ctl -D "$cluster/data" -l "$cluster/postgres.log" -o "$listen -p $port -k $cluster" -w start >/dev/null
export PGHOST="$cluster" PGPORT="$port" PGUSER="$(id -un)"
unset PGSERVICE PGSERVICEFILE PGHOSTADDR PGOPTIONS
createdb -w --maintenance-db=postgres "$database"
export PGDATABASE="$database"

if [[ "$snapshot" == --platform-mfa ]]; then
  snapshot="$cluster/snapshot.sqlite"
  node --disable-warning=ExperimentalWarning --import tsx scripts/postgres-platform-mfa.ts --snapshot "$snapshot"
  python3 scripts/rehearse-d1-postgres.py "$snapshot"
  JEEVIKA_PLATFORM_OPERATION_KEY="$(python3 -c 'import secrets; print(secrets.token_hex(32))')"
  export JEEVIKA_PLATFORM_OPERATION_KEY
  psql -Xq -v ON_ERROR_STOP=1 <<'SQL'
SET search_path TO jeevika_d1_rehearsal, pg_catalog, pg_temp;
\i infra/postgres-staging/clinical-rules.sql
\i infra/postgres-staging/tenant-isolation.sql
CREATE ROLE jeevika_staging_runtime LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOBYPASSRLS;
\set schema jeevika_d1_rehearsal
\i infra/postgres-staging/0030_clinic_manager_mfa_enrollment.sql
\i infra/postgres-staging/0031_platform_operations.sql
\i infra/postgres-staging/0032_hospital_activation_reissue.sql
\i infra/postgres-staging/0033_platform_operation_authorization.sql
\i infra/postgres-staging/runtime-privileges.sql
SQL
  node --import tsx scripts/postgres-platform-mfa.ts
  exit
fi

python3 scripts/rehearse-d1-postgres.py "$snapshot"
psql -Xq -v ON_ERROR_STOP=1 <<'SQL'
SET search_path TO jeevika_d1_rehearsal, pg_catalog, pg_temp;
DO $reset_fixture$
DECLARE tables text;
BEGIN
  SELECT string_agg(format('%I.%I',schemaname,tablename), ',') INTO tables
    FROM pg_tables WHERE schemaname='jeevika_d1_rehearsal' AND tablename<>'d1_migrations';
  EXECUTE 'TRUNCATE ' || tables || ' RESTART IDENTITY';
END;
$reset_fixture$;
\i infra/postgres-staging/clinical-rules.sql
\i infra/postgres-staging/tenant-isolation.sql
CREATE ROLE jeevika_smoke_app LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOBYPASSRLS;
GRANT USAGE ON SCHEMA jeevika_d1_rehearsal, pgcrypto TO jeevika_smoke_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA jeevika_d1_rehearsal TO jeevika_smoke_app;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA jeevika_d1_rehearsal TO jeevika_smoke_app;
REVOKE ALL ON jeevika_d1_rehearsal.d1_migrations FROM jeevika_smoke_app;
SQL
if ! node --import tsx scripts/postgres-staging-smoke.ts "$worker_bundle"; then
  sed -n -E 's/^.*\] ERROR:  /PostgreSQL test error: /p' "$cluster/postgres.log" >&2
  exit 1
fi
