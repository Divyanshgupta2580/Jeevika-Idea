import postgres from "postgres";
import worker, { type Env } from "./index";
import { PostgresDatabase } from "./postgres-database";

export { ClinicInventory, ClinicHub, OrgAudit, TriageSession } from "./index";

type StagingEnv = Env & {
  STAGING_DATABASE_ENGINE?: "d1" | "d1-paused" | "postgresql" | "postgresql-preview";
  STAGING_POSTGRES?: Hyperdrive;
};

const stagingOrigin = "https://jeevika-synthetic-staging.jeevika-health.workers.dev";

function verifySyntheticStaging(env: StagingEnv): void {
  if (env.ENVIRONMENT !== "staging" || env.DEMO_MODE !== "true" ||
      env.PUBLIC_ORIGIN !== stagingOrigin) {
    throw new Error("Invalid PostgreSQL synthetic staging configuration");
  }
}

function stagingBindings(env: StagingEnv, request?: Request): Env {
  const preview = env.STAGING_DATABASE_ENGINE === "postgresql-preview";
  if (!preview && env.STAGING_DATABASE_ENGINE !== "postgresql") return env;
  verifySyntheticStaging(env);
  let origin = stagingOrigin;
  if (preview) {
    const prefix = env.CF_VERSION_METADATA?.id.slice(0, 8);
    if (!prefix || !/^[a-f0-9]{8}$/.test(prefix)) throw new Error("Missing staging version metadata");
    origin = stagingOrigin.replace("https://", `https://${prefix}-`);
  }
  if ((request && new URL(request.url).origin !== origin) || !env.STAGING_POSTGRES?.connectionString) {
    throw new Error("Invalid PostgreSQL synthetic staging configuration");
  }
  const connectionString = env.STAGING_POSTGRES.connectionString;
  const database = new PostgresDatabase(async run => {
    const client = postgres(connectionString, { max: 1, fetch_types: false, prepare: false, connect_timeout: 5 });
    try {
      return await run(client);
    } finally {
      await client.end({ timeout: 2 });
    }
  }, preview ? "jeevika_staging_preview" : "jeevika_d1_rehearsal");
  return { ...env, PUBLIC_ORIGIN: origin, DB: database, PLATFORM_STAGING_OPERATIONS: true };
}

export default {
  async fetch(request: Request, env: StagingEnv, context: ExecutionContext) {
    let bindings: Env;
    const path = new URL(request.url).pathname;
    try {
      if (env.STAGING_DATABASE_ENGINE === "d1-paused") {
        verifySyntheticStaging(env);
        if (path !== "/healthz") {
          return new Response("Synthetic staging database migration in progress", {
            status: 503, headers: { "Cache-Control": "no-store", "Retry-After": "60" },
          });
        }
      }
      bindings = stagingBindings(env, request);
    } catch {
      return new Response("Synthetic staging database unavailable", { status: 503 });
    }
    const response = await worker.fetch(request, bindings, context);
    if (path !== "/healthz") return response;
    const engine = bindings === env ? (env.STAGING_DATABASE_ENGINE ?? "d1") : "postgresql";
    const health = new Response(response.body, response);
    health.headers.set("X-Jeevika-Staging-Database", engine);
    return health;
  },
  scheduled(controller: ScheduledController, env: StagingEnv) {
    if (env.STAGING_DATABASE_ENGINE === "d1-paused" || env.STAGING_DATABASE_ENGINE === "postgresql-preview") return;
    return worker.scheduled(controller, stagingBindings(env));
  },
};
