import postgres from "postgres";
import worker, { type Env } from "./index";
import { PostgresDatabase } from "./postgres-database";

export { ClinicInventory, ClinicHub, OrgAudit, TriageSession } from "./index";

type StagingEnv = Env & {
  STAGING_DATABASE_ENGINE?: "d1" | "postgresql";
  STAGING_POSTGRES?: Hyperdrive;
};

const stagingOrigin = "https://jeevika-synthetic-staging.jeevika-health.workers.dev";

function stagingBindings(env: StagingEnv): Env {
  if (env.STAGING_DATABASE_ENGINE !== "postgresql") return env;
  if (env.ENVIRONMENT !== "staging" || env.DEMO_MODE !== "true" ||
      env.PUBLIC_ORIGIN !== stagingOrigin || !env.STAGING_POSTGRES?.connectionString) {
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
  }, "jeevika_d1_rehearsal");
  return { ...env, DB: database };
}

export default {
  fetch(request: Request, env: StagingEnv, context: ExecutionContext) {
    let bindings: Env;
    try {
      bindings = stagingBindings(env);
    } catch {
      return new Response("Synthetic staging database unavailable", { status: 503 });
    }
    return worker.fetch(request, bindings, context);
  },
  scheduled(controller: ScheduledController, env: StagingEnv) {
    return worker.scheduled(controller, stagingBindings(env));
  },
};
