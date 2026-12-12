import assert from "node:assert/strict";
import { randomBytes } from "node:crypto";
import { convertV4MiniflareOptions, Miniflare } from "miniflare";
import postgres from "postgres";
import { z } from "zod";
import { demoPassword, seedDemo } from "../backend/local/seed";
import { seedWorkspaceDemo } from "../backend/local/workspace-demo";
import type { Env } from "../backend/src/context";
import { tenantDb } from "../backend/src/database";
import { app } from "../backend/src/index";
import { PostgresDatabase } from "../backend/src/postgres-database";

const host = process.env.PGHOST;
if (!host?.startsWith("/") || process.env.PGDATABASE !== "jeevika_pg_smoke") {
  throw new Error("A disposable local PostgreSQL smoke database is required");
}

// This role is created only in the disposable cluster. The backend never runs
// tests or handles requests as the migration owner.
const sql = postgres({
  host,
  database: process.env.PGDATABASE,
  user: "jeevika_smoke_app",
  max: 4,
});
const schema = "jeevika_d1_rehearsal";
const database = new PostgresDatabase((run) => run(sql), schema);
const environment: Env = {
  DB: database,
  ENVIRONMENT: "test",
  LOCAL_WORKSPACE_DEMO: "true",
};
const origin = "https://jeevika-synthetic-staging.jeevika-health.workers.dev";
const encountersResponse = z.object({ encounters: z.array(z.unknown()) });
const boardResponse = encountersResponse.extend({
  locations: z.array(z.unknown()),
  admissions: z.array(z.unknown()),
});

async function call(
  path: string,
  token?: string,
  body?: object,
  idempotencyKey?: string,
) {
  const headers = new Headers();
  if (body) headers.set("Content-Type", "application/json");
  if (token) headers.set("Authorization", `Bearer ${token}`);
  if (idempotencyKey) headers.set("Idempotency-Key", idempotencyKey);
  return app.request(
    `http://127.0.0.1/api/v1${path}`,
    {
      method: body ? "POST" : "GET",
      body: body ? JSON.stringify(body) : undefined,
      headers,
    },
    environment,
  );
}

async function request(
  path: string,
  status: number,
  token?: string,
  body?: object,
) {
  const response = await call(path, token, body);
  assert.equal(response.status, status, path);
  return response.json();
}

async function login(orgId: string, handle: string) {
  const response = z.object({ token: z.string() }).parse(
    await request("/auth/login", 200, undefined, {
      orgId,
      email: `${handle}@demo.test`,
      password: demoPassword,
    }),
  );
  return response.token;
}

try {
  await seedDemo(database);
  await seedWorkspaceDemo(environment);

  const north = tenantDb({ db: database, orgId: "demo" });
  const other = tenantDb({ db: database, orgId: "other-org" });
  const northRows = await north
    .statement("SELECT COUNT(*) AS total FROM encounters WHERE org_id=:org")
    .first<{ total: number }>();
  assert.ok(northRows && northRows.total >= 6);
  assert.deepEqual(
    await other
      .statement("SELECT COUNT(*) AS total FROM encounters WHERE org_id=:org")
      .first(),
    { total: 0 },
  );
  const equipment = await north
    .statement("SELECT id FROM command_equipment WHERE org_id=:org LIMIT 1")
    .first<{ id: string }>();
  assert.ok(equipment);
  const conditionalWrite = (id: string) =>
    north.batch([
      north.statement(
        "UPDATE command_equipment SET quantity=quantity WHERE org_id=:org AND id=?",
        id,
      ),
      north.statement(
        "UPDATE command_equipment SET quantity=quantity WHERE org_id=:org AND id=? AND changes()=1",
        equipment.id,
      ),
    ]);
  assert.deepEqual(
    (await conditionalWrite(crypto.randomUUID())).map(
      (result) => result.meta.changes,
    ),
    [0, 0],
  );
  assert.deepEqual(
    (await conditionalWrite(equipment.id)).map((result) => result.meta.changes),
    [1, 1],
  );

  await assert.rejects(
    sql.begin(async (client) => {
      await client`SELECT set_config('search_path', ${schema}, true), set_config('jeevika.org_id', 'demo', true)`;
      const [result] =
        await client`SELECT count(*)::int AS total FROM users WHERE org_id = 'other-org'`;
      assert.equal(result?.total, 0);
      await client`INSERT INTO clinics(org_id,id,name) VALUES ('other-org','forbidden-probe','Synthetic forbidden write')`;
    }),
    { code: "42501" },
  );

  const [withoutScope] =
    await sql`SELECT count(*)::int AS total FROM ${sql(schema)}.clinics`;
  assert.equal(withoutScope?.total, 0);

  const [doctor, eastDoctor, otherDoctor, admin, cashier] = await Promise.all([
    login("demo", "doctor"),
    login("demo", "east-doctor"),
    login("other-org", "doctor"),
    login("demo", "admin"),
    login("demo", "cashier"),
  ]);
  const encounters = encountersResponse.parse(
    await request("/encounters", 200, doctor),
  );
  assert.ok(encounters.encounters.length >= 6);
  assert.deepEqual(
    encountersResponse.parse(await request("/encounters", 200, eastDoctor))
      .encounters,
    [],
  );
  assert.deepEqual(
    encountersResponse.parse(await request("/encounters", 200, otherDoctor))
      .encounters,
    [],
  );
  const board = boardResponse.parse(
    await request("/clinical/ipd/board", 200, admin),
  );
  assert.equal(board.locations.length, 3);
  assert.deepEqual(board.encounters, []);
  assert.deepEqual(board.admissions, []);
  await request("/clinical/pharmacy/inventory?clinicId=north", 200, admin);
  await request("/clinical/command/hq/finance", 200, admin);

  const pending = await north
    .statement(
      `SELECT p.id FROM signed_prescriptions p WHERE p.org_id=:org AND NOT EXISTS (
      SELECT 1 FROM reservations r WHERE r.org_id=p.org_id AND r.prescription_id=p.id)`,
    )
    .first<{ id: string }>();
  assert.ok(pending);
  const checkout = {
    prescriptionId: pending.id,
    expectedTotalPaise: 5000,
    cashReceived: true,
    taxMode: "intra",
  };
  const checkoutKey = crypto.randomUUID();
  const payments = await Promise.all([
    call("/clinical/pharmacy/checkout", cashier, checkout, checkoutKey),
    call("/clinical/pharmacy/checkout", cashier, checkout, checkoutKey),
  ]);
  assert.deepEqual(
    payments.map((response) => response.status).sort(),
    [200, 201],
  );
  const receipt = z.object({ id: z.string() });
  assert.equal(
    receipt.parse(await payments[0]!.json()).id,
    receipt.parse(await payments[1]!.json()).id,
  );

  const fulfilled = await north
    .statement(
      "SELECT encounter_id AS encounterId FROM continuity_dispensed_lines WHERE org_id=:org LIMIT 1",
    )
    .first<{ encounterId: string }>();
  assert.ok(fulfilled);
  const changed = await north
    .statement(
      "UPDATE consents SET revoked_at=? WHERE org_id=:org AND encounter_id=? AND purpose='care'",
      new Date().toISOString(),
      fulfilled.encounterId,
    )
    .run();
  assert.equal(changed.meta.changes, 1);
  assert.equal(
    await north
      .statement(
        "SELECT encounter_id FROM continuity_dispensed_lines WHERE org_id=:org AND encounter_id=?",
        fulfilled.encounterId,
      )
      .first(),
    null,
  );
  assert.ok(
    await north
      .statement(
        "SELECT id FROM encounters WHERE org_id=:org AND id=?",
        fulfilled.encounterId,
      )
      .first(),
  );

  const [health] = await sql.begin(async (client) => {
    await client`SELECT set_config('search_path', ${schema}, true), set_config('jeevika.org_id', 'demo', true)`;
    return client`
      SELECT
        (SELECT count(*)::int FROM inventory_batches WHERE qty_units < 0 OR reserved_units < 0 OR reserved_units > qty_units) AS invalid_stock,
        (SELECT count(*)::int FROM (
          SELECT j.id FROM journals j JOIN journal_lines l ON l.org_id=j.org_id AND l.journal_id=j.id
          WHERE j.status='posted' GROUP BY j.id HAVING sum(l.debit_paise) <> sum(l.credit_paise)
        ) bad) AS unbalanced_journals,
        (SELECT count(*)::int FROM sales WHERE status='completed') AS sales,
        (SELECT count(*)::int FROM goods_receipts) AS receipts,
        (SELECT count(*)::int FROM care_admissions WHERE discharged_at IS NULL) AS admissions
    `;
  });
  assert.deepEqual(health, {
    invalid_stock: 0,
    unbalanced_journals: 0,
    sales: 2,
    receipts: 1,
    admissions: 1,
  });
  console.log(
    JSON.stringify({
      workflows: "synthetic workspace seed",
      tenantIsolation: "pass",
      consentRevocation: "pass",
      concurrentCheckoutReplay: "pass",
      ...health,
    }),
  );

  const scriptPath = process.argv[2];
  if (scriptPath) {
    const port = z.coerce
      .number()
      .int()
      .min(1)
      .max(65535)
      .parse(process.env.PGPORT);
    const password = randomBytes(24).toString("hex");
    // This credential only exists in the disposable loopback PostgreSQL instance.
    const [change] = await sql<{ statement: string }[]>`
      SELECT format('ALTER ROLE CURRENT_USER PASSWORD %L', ${password}::text) AS statement`;
    assert.ok(change);
    await sql.unsafe(change.statement);
    const options = {
      modules: true,
      scriptPath,
      compatibilityDate: "2026-10-17",
      compatibilityFlags: ["nodejs_compat"],
      bindings: {
        ENVIRONMENT: "staging",
        DEMO_MODE: "true",
        PUBLIC_ORIGIN: origin,
        STAGING_DATABASE_ENGINE: "postgresql",
      },
      hyperdrives: {
        STAGING_POSTGRES: `postgresql://jeevika_smoke_app:${password}@127.0.0.1:${port}/jeevika_pg_smoke`,
      },
    };
    const worker = new Miniflare(convertV4MiniflareOptions(options));
    try {
      const authentication = await worker.dispatchFetch(
        `${origin}/api/v1/auth/login`,
        {
          method: "POST",
          headers: { "Content-Type": "application/json" },
          body: JSON.stringify({
            orgId: "demo",
            email: "doctor@demo.test",
            password: demoPassword,
          }),
        },
      );
      assert.equal(authentication.status, 200);
      const { token } = z
        .object({ token: z.string() })
        .parse(await authentication.json());
      const queue = await worker.dispatchFetch(`${origin}/api/v1/encounters`, {
        headers: { Authorization: `Bearer ${token}` },
      });
      assert.equal(queue.status, 200);
      assert.ok(
        encountersResponse.parse(await queue.json()).encounters.length > 0,
      );
      await worker.setOptions(
        convertV4MiniflareOptions({
          ...options,
          bindings: { ...options.bindings, ENVIRONMENT: "production" },
        }),
      );
      assert.equal(
        (await worker.dispatchFetch(`${origin}/healthz`)).status,
        503,
      );
      console.log(
        JSON.stringify({
          workerdPostgresLogin: "pass",
          workerdPostgresQueue: "pass",
          rejectsProductionBinding: "pass",
        }),
      );
    } finally {
      await worker.dispose();
    }
  }
} finally {
  await sql.end({ timeout: 2 });
}
