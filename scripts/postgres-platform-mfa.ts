import assert from "node:assert/strict";
import { spawnSync } from "node:child_process";
import { randomBytes, randomUUID } from "node:crypto";
import { readFileSync } from "node:fs";
import { basename } from "node:path";
import test from "node:test";
import postgres from "postgres";
import { LocalDatabase } from "../backend/local/database";
import { clinicalMigrationPaths } from "../backend/local/migrate";
import {
  generateTotpForStep,
  generateTotpSecret,
} from "../backend/src/auth-crypto";
import type { Env } from "../backend/src/context";
import type { Database, WriteResult } from "../backend/src/database";
import { app } from "../backend/src/index";
import { PostgresDatabase } from "../backend/src/postgres-database";
import { passwordHash, tokenHash } from "../backend/src/security";
import { sealTotpSecret } from "../backend/src/totp-storage";

if (process.argv[2] === "--snapshot") {
  const path = process.argv[3];
  assert(
    path &&
      /^\/(?:private\/)?tmp\/jeevika-staging-pg\.[a-zA-Z0-9]+\/snapshot\.sqlite$/.test(
        path,
      ),
  );
  const db = new LocalDatabase(path);
  db.raw.exec(
    "CREATE TABLE d1_migrations(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT NOT NULL UNIQUE)",
  );
  for (const file of clinicalMigrationPaths.filter(
    (file) => basename(file) < "0030_",
  )) {
    db.raw.exec(readFileSync(file, "utf8"));
    db.raw
      .prepare("INSERT INTO d1_migrations(name) VALUES(?)")
      .run(basename(file));
  }
  db.close();
} else {
  await verify();
}

async function verify() {
  const host = process.env.PGHOST;
  const port = Number(process.env.PGPORT);
  const signingKey = process.env.JEEVIKA_PLATFORM_OPERATION_KEY;
  assert(
    host &&
      /^\/(?:private\/)?tmp\/jeevika-staging-pg\.[a-zA-Z0-9]+$/.test(host),
  );
  assert(process.env.PGDATABASE === "neondb" && Number.isInteger(port));
  assert(signingKey && /^[a-f0-9]{64}$/.test(signingKey));
  const params = { host, port, database: "neondb", max: 1 };
  const owner = postgres({ ...params, user: process.env.PGUSER });
  const first = postgres({ ...params, user: "jeevika_staging_runtime" });
  const second = postgres({ ...params, user: "jeevika_staging_runtime" });
  const schema = "jeevika_d1_rehearsal";
  const orgs = "/platform/organizations";
  const rotate = `${orgs}/activation/reissue`;
  const activate = `${orgs}/activate`;
  const audit = "/platform/audit/verify";
  const origin = "https://synthetic-platform.test";
  const storageKey = randomBytes(32).toString("base64url");
  const routes = [
    new PostgresDatabase((run) => run(first), schema),
    new PostgresDatabase((run) => run(second), schema),
  ] as const;
  type Client = typeof first;
  const iso = () => new Date().toISOString();
  const past = "2000-01-01T00:00:00.000Z";
  const digest = (grant: string) =>
    tokenHash(`platform-admin-activation:${grant}`);
  const env: Omit<Env, "DB"> = {
    ENVIRONMENT: "staging",
    PUBLIC_ORIGIN: origin,
    DEMO_MODE: "true",
    PLATFORM_STAGING_OPERATIONS: true,
    ENFORCE_PRIVILEGED_MFA: "true",
    ENFORCE_STEP_UP: "true",
    PLATFORM_OPERATION_KEY: signingKey,
    AUTH_TOTP_ENCRYPTION_KEY: storageKey,
  };
  type Target = {
    slug: string;
    email: string;
    password: string;
    grant: string;
  };

  function scoped<T>(
    client: Client,
    tenant: string,
    work: (tx: postgres.TransactionSql) => Promise<T>,
  ) {
    return client.begin(async (tx) => {
      await tx`SET LOCAL search_path TO jeevika_d1_rehearsal, pg_catalog, pg_temp`;
      await tx`SELECT set_config('jeevika.org_id',${tenant},true)`;
      return work(tx);
    });
  }
  function call(
    database: Database,
    tenant: string,
    path: string,
    body?: object,
    token?: string,
    overrides: Partial<Env> = {},
  ) {
    return app.request(
      `${origin}/api/v1${path}`,
      {
        method: body ? "POST" : "GET",
        headers: {
          "Content-Type": "application/json",
          ...(token ? { Authorization: `Bearer ${token}` } : {}),
        },
        ...(body ? { body: JSON.stringify(body) } : {}),
      },
      {
        ...env,
        DB: database,
        PLATFORM_SUPER_ADMINS: `${tenant}/super-a,${tenant}/super-b`,
        ...overrides,
      },
    );
  }
  async function http<T>(
    database: Database,
    tenant: string,
    path: string,
    status: number,
    body?: object,
    token?: string,
  ): Promise<T> {
    const response = await call(database, tenant, path, body, token);
    assert.equal(response.status, status, path);
    return response.json() as Promise<T>;
  }
  async function login(
    tenant: string,
    user: string,
    pass: string,
    database: Database,
  ) {
    const email = `${user}@demo.test`;
    const secret = generateTotpSecret();
    const sealed = await sealTotpSecret(
      { ...env, DB: routes[0] },
      tenant,
      user,
      secret,
    );
    const salt = randomUUID();
    const hash = await passwordHash(pass, salt);
    await scoped(owner, tenant, async (tx) => {
      await tx`INSERT INTO clinics(org_id,id,name) VALUES(${tenant},'hq','Synthetic test') ON CONFLICT DO NOTHING`;
      await tx`INSERT INTO users(org_id,id,clinic_id,email,role,password_salt,password_hash)
        VALUES(${tenant},${user},'hq',${email},'HOSPITAL_ADMIN',${salt},${hash})`;
      await tx`INSERT INTO staff_mfa_factors(org_id,user_id,method,secret_b32,verified,created_at,verified_at)
        VALUES(${tenant},${user},'totp',${sealed},1,${iso()},${iso()})`;
    });
    const { challengeId } = await http<{ challengeId: string }>(
      database,
      tenant,
      "/auth/login",
      200,
      { orgId: tenant, email, password: pass },
    );
    const code = await generateTotpForStep(
      secret,
      Math.floor(Date.now() / 30000),
    );
    const result = await http<{ token: string; principal: { role: string } }>(
      database,
      tenant,
      "/auth/mfa/verify",
      200,
      { orgId: tenant, challengeId, code },
    );
    assert.equal(
      result.principal.role,
      user === "ordinary" ? "HOSPITAL_ADMIN" : "SUPER_ADMIN",
    );
    return result.token;
  }
  async function setup(name: string) {
    const tenant = `issuer-${name}`;
    const password = randomBytes(24).toString("hex");
    const token = await login(tenant, "super-a", password, routes[0]);
    async function provision(suffix = "a"): Promise<Target> {
      const slug = `test-${name}-${suffix}`;
      const email = `${slug}@demo.test`;
      const { grant } = await http<{ grant: string }>(
        routes[0],
        tenant,
        orgs,
        201,
        {
          name: "Synthetic hospital",
          slug,
          adminEmail: email,
          adminName: "Synthetic Initial Admin",
          password,
        },
        token,
      );
      assert(grant.length === 72);
      return { slug, email, password, grant };
    }
    return { tenant, password, token, provision };
  }
  function requestRotation(target: Target) {
    return { slug: target.slug, email: target.email };
  }
  async function activationBody(target: Target, grant = target.grant) {
    const secret = generateTotpSecret();
    return {
      orgId: target.slug,
      email: target.email,
      password: target.password,
      grant,
      secret,
      code: await generateTotpForStep(secret, Math.floor(Date.now() / 30000)),
    };
  }
  async function state(target: Target) {
    return scoped(first, target.slug, async (tx) => {
      const [record] = await tx<
        {
          hash: string;
          consumed: boolean;
          factors: number;
          password_hash: string;
          encrypted: boolean;
          recovery: number;
        }[]
      >`SELECT g.grant_hash AS hash,g.consumed_at IS NOT NULL AS consumed,u.password_hash,
        (SELECT count(*)::int FROM staff_mfa_factors f WHERE f.org_id=u.org_id AND f.user_id=u.id) AS factors,
        coalesce(f.secret_b32 LIKE 'v1.%',false) AS encrypted,
        coalesce(jsonb_array_length(f.recovery_hashes_json::jsonb),0) AS recovery
        FROM platform_admin_activations g JOIN users u ON u.org_id=g.org_id AND u.id=g.user_id
        LEFT JOIN staff_mfa_factors f ON f.org_id=g.org_id AND f.user_id=g.user_id
        WHERE g.org_id=${target.slug}`;
      assert(record);
      return record;
    });
  }
  async function enrolled(target: Target, passwordHashBefore: string) {
    const result = await state(target);
    assert(
      result.consumed &&
        result.factors === 1 &&
        result.encrypted &&
        result.recovery === 8,
    );
    assert(result.password_hash === passwordHashBefore);
  }
  function inspectAudit(tenant: string) {
    return scoped(first, tenant, async (tx) => {
      const [row] = await tx<
        {
          result: {
            verified: boolean;
            signedRecords: number;
            unsignedRecords: number;
          };
        }[]
      >`SELECT platform_verify_audit(${tenant}) AS result`;
      assert(row);
      return row.result;
    });
  }
  const arm = (
    db: Database,
    wait: () => Promise<void>,
    kind: "rotate" | "activate",
    afterCommit = false,
  ): Database => {
    return {
      forOrganization: (org) =>
        arm(db.forOrganization?.(org) ?? db, wait, kind, afterCommit),
      prepare(sql) {
        const prepared = db.prepare(sql);
        if (
          kind !== "rotate" ||
          !sql.includes("INSERT INTO platform_activation_reissues")
        )
          return prepared;
        return {
          bind: (...bindings) => {
            const bound = prepared.bind(...bindings);
            return {
              bind: (...next) => bound.bind(...next),
              all: () => bound.all(),
              run: () => bound.run(),
              async first<T>() {
                await wait();
                const result = await bound.first<T>();
                if (afterCommit)
                  throw new Error(
                    "Synthetic response interrupted after commit",
                  );
                return result;
              },
            };
          },
          first: () => prepared.first(),
          all: () => prepared.all(),
          run: () => prepared.run(),
        };
      },
      async batch(statements): Promise<WriteResult[]> {
        if (kind === "activate") await wait();
        const result = await db.batch(statements);
        if (afterCommit && kind === "activate")
          throw new Error("Synthetic response interrupted after commit");
        return result;
      },
    };
  };
  function barrier() {
    let arrivals = 0;
    let release: (() => void) | undefined;
    const rendezvous = new Promise<void>((resolve) => {
      release = resolve;
    });
    return {
      arrivals: () => arrivals,
      async wait() {
        arrivals++;
        if (arrivals === 2) release?.();
        const timer = AbortSignal.timeout(5000);
        await new Promise<void>((resolve, reject) => {
          timer.addEventListener(
            "abort",
            () =>
              reject(
                new Error(
                  "Concurrent requests did not reach the write boundary",
                ),
              ),
            { once: true },
          );
          void rendezvous.then(resolve);
        });
      },
    };
  }
  const statuses = (a: Response, b: Response) =>
    [a.status, b.status].sort((l, r) => l - r);
  const noop = async () => undefined;
  const pids = await Promise.all(
    [first, second].map(async (client) => {
      const [row] = await client<
        { pid: number }[]
      >`SELECT pg_backend_pid() AS pid`;
      assert(row);
      return row.pid;
    }),
  );
  assert(pids[0] !== pids[1], "Independent PostgreSQL connections required");
  console.log("Separate PostgreSQL backends verified for paired requests");

  try {
    await test("route and database require Worker authority, a recent session, and the registered scope", async () => {
      const { tenant, password, token, provision } = await setup("authorize");
      const target = await provision();
      const ordinary = await login(tenant, "ordinary", password, routes[1]);
      await http(
        routes[1],
        tenant,
        rotate,
        403,
        requestRotation(target),
        ordinary,
      );
      await http(
        routes[0],
        tenant,
        rotate,
        404,
        { slug: target.slug, email: "other@demo.test" },
        token,
      );
      await http(
        routes[0],
        tenant,
        rotate,
        404,
        { slug: "another-tenant", email: target.email },
        token,
      );
      const otherBody = {
        ...(await activationBody(target)),
        orgId: "another-tenant",
      };
      await http(routes[1], tenant, activate, 403, otherBody);
      await http(routes[1], tenant, activate, 403, {
        ...(await activationBody(target)),
        email: "other@demo.test",
      });
      await assert.rejects(
        scoped(first, tenant, async (tx) => {
          await tx`INSERT INTO platform_activation_reissues(org_id,id,slug,created_by,session_hash,request_email,replacement_hash,created_at)
          VALUES(${tenant},${randomUUID()},${target.slug},'ordinary',${await tokenHash(ordinary)},${target.email},
            ${await digest(target.grant)},${iso()})`;
        }),
        { code: "42501" },
      );
      const before = await state(target);
      const unavailable = await call(
        routes[0],
        tenant,
        rotate,
        requestRotation(target),
        token,
        { PLATFORM_OPERATION_KEY: undefined },
      );
      assert.equal(unavailable.status, 503);
      const mismatched = await call(
        routes[0],
        tenant,
        rotate,
        requestRotation(target),
        token,
        { PLATFORM_OPERATION_KEY: randomBytes(32).toString("hex") },
      );
      assert.equal(mismatched.status, 403);
      // Change the session after the Worker authorizes it and before PostgreSQL
      // sees the write. The database must still reject the operation.
      const stale = arm(
        routes[0],
        async () => {
          await scoped(owner, tenant, async (tx) => {
            await tx`UPDATE sessions SET step_up_until=${past} WHERE org_id=${tenant} AND user_id='super-a'`;
          });
        },
        "rotate",
      );
      await http(stale, tenant, rotate, 403, requestRotation(target), token);
      await http(
        routes[0],
        tenant,
        rotate,
        403,
        requestRotation(target),
        token,
      );
      const secondToken = await login(tenant, "super-b", password, routes[1]);
      const revoked = arm(
        routes[0],
        async () => {
          await http(routes[1], tenant, "/auth/logout", 200, {}, secondToken);
        },
        "rotate",
      );
      await http(
        revoked,
        tenant,
        rotate,
        403,
        requestRotation(target),
        secondToken,
      );
      await http(
        routes[0],
        tenant,
        rotate,
        401,
        requestRotation(target),
        secondToken,
      );
      assert((await state(target)).hash === before.hash);
      assert.equal((await inspectAudit(tenant)).signedRecords, 1);
    });

    await test("expired, superseded and enrolled grants keep the original credentials and enforce enrollment once", async () => {
      const { tenant, token, provision } = await setup("expiry");
      const target = await provision();
      await scoped(owner, target.slug, async (tx) => {
        await tx`UPDATE platform_admin_activations SET expires_at=${past} WHERE org_id=${target.slug}`;
      });
      const before = await state(target);
      const original = await activationBody(target);
      await http(routes[0], tenant, activate, 403, original);
      const firstGrant = await http<{ grant: string }>(
        routes[0],
        tenant,
        rotate,
        201,
        requestRotation(target),
        token,
      );
      const secondGrant = await http<{ grant: string }>(
        routes[0],
        tenant,
        rotate,
        201,
        requestRotation(target),
        token,
      );
      await http(routes[1], tenant, activate, 403, {
        ...original,
        grant: firstGrant.grant,
      });
      const result = await http<{ verified: boolean; recoveryCodes: string[] }>(
        routes[1],
        tenant,
        activate,
        200,
        { ...original, grant: secondGrant.grant },
      );
      assert(result.verified && result.recoveryCodes.length === 8);
      await http(
        routes[0],
        tenant,
        rotate,
        409,
        requestRotation(target),
        token,
      );
      await enrolled(target, before.password_hash);
      const summary = await scoped(first, tenant, async (tx) => {
        const [row] = await tx<
          { total: number; expired: number; redacted: boolean }[]
        >`SELECT count(*)::int AS total,
          count(*) FILTER (WHERE previous_expired)::int AS expired,
          bool_and(session_hash IS NULL AND request_email IS NULL AND replacement_hash IS NULL) AS redacted
          FROM platform_activation_reissues WHERE org_id=${tenant}`;
        return row;
      });
      assert(
        summary &&
          summary.total === 2 &&
          summary.expired === 1 &&
          summary.redacted,
      );
    });

    await test("concurrent reissue and reissue leave exactly one usable replacement", async () => {
      const { tenant, password, token, provision } =
        await setup("two-rotations");
      const secondToken = await login(tenant, "super-b", password, routes[1]);
      const target = await provision();
      const before = await state(target);
      const gate = barrier();
      const [a, b] = await Promise.all([
        call(
          arm(routes[0], gate.wait, "rotate"),
          tenant,
          rotate,
          requestRotation(target),
          token,
        ),
        call(
          arm(routes[1], gate.wait, "rotate"),
          tenant,
          rotate,
          requestRotation(target),
          secondToken,
        ),
      ]);
      assert.deepEqual(statuses(a, b), [201, 201]);
      assert.equal(gate.arrivals(), 2);
      const [ar, br] = await Promise.all([
        a.json() as Promise<{ grant: string }>,
        b.json() as Promise<{ grant: string }>,
      ]);
      assert(ar.grant !== br.grant);
      const saved = await state(target);
      const winner =
        (await digest(ar.grant)) === saved.hash ? ar.grant : br.grant;
      assert((await digest(winner)) === saved.hash);
      const prior = winner === ar.grant ? br.grant : ar.grant;
      const body = await activationBody(target);
      await http(routes[0], tenant, activate, 403, { ...body, grant: prior });
      await http(routes[1], tenant, activate, 200, { ...body, grant: winner });
      await enrolled(target, before.password_hash);
      assert.equal((await inspectAudit(tenant)).signedRecords, 3);
      console.log(
        "reissue/reissue: 201,201; one current grant and one enrollment",
      );
    });

    await test("concurrent activation and activation enroll at most one factor", async () => {
      const { tenant, provision } = await setup("two-activations");
      const target = await provision();
      const before = await state(target);
      const gate = barrier();
      const [a, b] = await Promise.all([
        call(
          arm(routes[0], gate.wait, "activate"),
          tenant,
          activate,
          await activationBody(target),
        ),
        call(
          arm(routes[1], gate.wait, "activate"),
          tenant,
          activate,
          await activationBody(target),
        ),
      ]);
      assert.deepEqual(statuses(a, b), [200, 403]);
      assert.equal(gate.arrivals(), 2);
      await enrolled(target, before.password_hash);
      console.log("activation/activation: 200,403; one persisted factor");
    });

    await test("concurrent reissue and activation resolve safely in either ordering", async () => {
      const { tenant, token, provision } = await setup("mixed");
      const target = await provision();
      const before = await state(target);
      const gate = barrier();
      const body = await activationBody(target);
      const [issue, use] = await Promise.all([
        call(
          arm(routes[0], gate.wait, "rotate"),
          tenant,
          rotate,
          requestRotation(target),
          token,
        ),
        call(arm(routes[1], gate.wait, "activate"), tenant, activate, body),
      ]);
      assert.equal(gate.arrivals(), 2);
      if (issue.status === 201) {
        assert.equal(use.status, 403);
        const replacement = (await issue.json()) as { grant: string };
        await http(routes[0], tenant, activate, 200, {
          ...body,
          grant: replacement.grant,
        });
      } else {
        assert.equal(issue.status, 409);
        assert.equal(use.status, 200);
      }
      await http(routes[1], tenant, activate, 403, body);
      await enrolled(target, before.password_hash);
      console.log(
        `reissue/activation: ${issue.status},${use.status}; one persisted factor`,
      );
    });

    await test("a skipped authenticator insert rolls back consumption at commit", async () => {
      const { tenant, provision } = await setup("atomic");
      const target = await provision();
      const before = await state(target);
      const body = await activationBody(target);
      await scoped(owner, target.slug, async (tx) => {
        await tx`CREATE FUNCTION synthetic_skip_factor() RETURNS trigger LANGUAGE plpgsql AS $$ BEGIN RETURN NULL; END $$`;
        await tx`CREATE TRIGGER synthetic_skip_factor BEFORE INSERT ON staff_mfa_factors
          FOR EACH ROW EXECUTE FUNCTION synthetic_skip_factor()`;
      });
      try {
        await http(routes[0], tenant, activate, 403, body);
        const failed = await state(target);
        assert(
          !failed.consumed &&
            failed.factors === 0 &&
            failed.hash === before.hash,
        );
      } finally {
        await scoped(owner, target.slug, async (tx) => {
          await tx`DROP TRIGGER synthetic_skip_factor ON staff_mfa_factors`;
          await tx`DROP FUNCTION synthetic_skip_factor()`;
        });
      }
      await http(routes[1], tenant, activate, 200, body);
      await enrolled(target, before.password_hash);
    });

    await test("an unavailable signer rolls back the grant change and leaves the audit head intact", async () => {
      const { tenant, token, provision } = await setup("signer");
      const target = await provision();
      const before = await state(target);
      const chain = await inspectAudit(tenant);
      await scoped(owner, tenant, async (tx) => {
        await tx`ALTER TABLE platform_audit_chain ADD CONSTRAINT synthetic_signer_down
          CHECK (kind<>'platform_activation_reissues') NOT VALID`;
      });
      try {
        await http(
          routes[0],
          tenant,
          rotate,
          500,
          requestRotation(target),
          token,
        );
        const failed = await state(target);
        assert(
          failed.hash === before.hash &&
            !failed.consumed &&
            failed.factors === 0,
        );
        assert.deepEqual(await inspectAudit(tenant), chain);
      } finally {
        await scoped(owner, tenant, async (tx) => {
          await tx`ALTER TABLE platform_audit_chain DROP CONSTRAINT synthetic_signer_down`;
        });
      }
      await http(
        routes[0],
        tenant,
        rotate,
        201,
        requestRotation(target),
        token,
      );
      assert.equal((await inspectAudit(tenant)).signedRecords, 2);
    });

    await test("ambiguous responses preserve the committed mutation, safely resolved by reissue or fresh sign-in", async () => {
      const { tenant, token, provision } = await setup("interrupt");
      const target = await provision();
      const before = await state(target);
      await http(
        arm(routes[0], noop, "rotate", true),
        tenant,
        rotate,
        500,
        requestRotation(target),
        token,
      );
      assert((await state(target)).hash !== before.hash);
      assert.equal((await inspectAudit(tenant)).signedRecords, 2);
      const { grant } = await http<{ grant: string }>(
        routes[1],
        tenant,
        rotate,
        201,
        requestRotation(target),
        token,
      );
      const body = await activationBody(target, grant);
      await http(
        arm(routes[0], noop, "activate", true),
        tenant,
        activate,
        500,
        body,
      );
      await http(routes[1], tenant, activate, 403, body);
      await enrolled(target, before.password_hash);
      const response = await http<{
        mfaRequired: boolean;
        challengeId: string;
      }>(routes[1], tenant, "/auth/login", 200, {
        orgId: target.slug,
        email: target.email,
        password: target.password,
      });
      assert(response.mfaRequired);
      const code = await generateTotpForStep(
        body.secret,
        Math.floor(Date.now() / 30000) + 1,
      );
      const signedIn = await http<{
        token: string;
        principal: { orgId: string; role: string };
      }>(routes[1], tenant, "/auth/mfa/verify", 200, {
        orgId: target.slug,
        challengeId: response.challengeId,
        code,
      });
      assert(
        signedIn.principal.orgId === target.slug &&
          signedIn.principal.role === "HOSPITAL_ADMIN",
      );
      await http(routes[1], tenant, "/auth/logout", 200, {}, signedIn.token);
    });

    await test("replay and privilege refresh retain the database boundary and forced RLS", async () => {
      const { tenant, token, provision } = await setup("acl");
      const target = await provision();
      await http(
        routes[0],
        tenant,
        rotate,
        201,
        requestRotation(target),
        token,
      );
      const files = [
        "0031_platform_operations.sql",
        "0032_hospital_activation_reissue.sql",
        "0033_platform_operation_authorization.sql",
        "runtime-privileges.sql",
      ];
      for (const filename of files) {
        const child = spawnSync(
          "psql",
          [
            "-Xq",
            "-v",
            "ON_ERROR_STOP=1",
            "-v",
            `schema=${schema}`,
            "-f",
            `infra/postgres-staging/${filename}`,
          ],
          { encoding: "utf8", timeout: 15000 },
        );
        assert.equal(
          child.status,
          0,
          `${filename} failed during replay or reconciliation`,
        );
      }
      const grants = await scoped(first, tenant, async (tx) => {
        const [row] = await tx`SELECT
          has_table_privilege('platform_organizations','UPDATE,DELETE') AS registry_mutation,
          has_table_privilege('platform_activation_reissues','UPDATE,DELETE') AS reissue_mutation,
          has_table_privilege('platform_audit_chain','INSERT,UPDATE,DELETE') AS chain_mutation,
          has_table_privilege('platform_audit_heads','INSERT,UPDATE,DELETE') AS head_mutation,
          has_table_privilege('platform_operation_keys','SELECT,INSERT,UPDATE,DELETE') AS operation_key,
          has_table_privilege('platform_audit_keys','SELECT,INSERT,UPDATE,DELETE') AS audit_key,
          has_column_privilege('platform_admin_activations','grant_hash','UPDATE') AS grant_update,
          has_column_privilege('platform_admin_activations','expires_at','UPDATE') AS expiry_update,
          has_function_privilege('platform_authorize_sensitive_write()','EXECUTE') AS attest_execute,
          has_function_privilege('platform_assert_activation_complete()','EXECUTE') AS complete_execute,
          has_function_privilege('platform_rotate_activation()','EXECUTE') AS rotate_execute,
          has_function_privilege('platform_sign_audit()','EXECUTE') AS sign_execute,
          has_function_privilege('platform_provision_org()','EXECUTE') AS provision_execute`;
        return row;
      });
      assert(grants && Object.values(grants).every((value) => value === false));
      const counts = await scoped(first, target.slug, async (tx) => {
        const [row] =
          await tx`SELECT (SELECT count(*)::int FROM platform_activation_reissues WHERE org_id=${tenant}) AS foreign_reissues,
          (SELECT count(*)::int FROM pg_class WHERE oid IN ('platform_admin_activations'::regclass,
            'platform_activation_reissues'::regclass,'platform_organizations'::regclass,
            'platform_audit_chain'::regclass,'platform_audit_heads'::regclass) AND relrowsecurity AND relforcerowsecurity) AS forced`;
        return row;
      });
      assert.deepEqual({ ...counts }, { foreign_reissues: 0, forced: 5 });
      const auditResult = await http<{
        verified: boolean;
        signedRecords: number;
      }>(routes[0], tenant, audit, 200, undefined, token);
      assert(auditResult.verified && auditResult.signedRecords === 2);
      await http(
        routes[0],
        tenant,
        rotate,
        201,
        requestRotation(target),
        token,
      );
      assert.equal((await inspectAudit(tenant)).signedRecords, 3);
    });

    await test("audit detects tampering, deletion and invalid heads, and classifies unsigned legacy rows", async () => {
      const { tenant, provision, token } = await setup("audit");
      const target = await provision();
      await http(
        routes[0],
        tenant,
        rotate,
        201,
        requestRotation(target),
        token,
      );
      await scoped(owner, tenant, async (tx) => {
        await tx`INSERT INTO patients(org_id,id,name,birth_date,gender,language,synthetic)
          VALUES(${tenant},'p','Synthetic person','2000-01-01','unknown','en-IN',1)`;
        await tx`INSERT INTO encounters(org_id,id,patient_id,clinic_id,chief_complaint,answers_json,red_flags_json,status,created_at)
          VALUES(${tenant},'enc','p','hq','Synthetic audit fixture','{}','[]','reviewed',${iso()})`;
        await tx`ALTER TABLE activity DISABLE TRIGGER platform_audit_activity`;
        await tx`INSERT INTO activity(org_id,id,encounter_id,actor_id,action,created_at)
          VALUES(${tenant},'legacy','enc','super-a','synthetic.legacy',${iso()})`;
        await tx`ALTER TABLE activity ENABLE TRIGGER platform_audit_activity`;
        const [protectedPayload] = await tx<{ redacted: boolean }[]>`SELECT
          (payload - ARRAY['org_id','id','slug','created_by','created_at','expires_at','previous_expired','session_hash','request_email','replacement_hash'])='{}'::jsonb
          AND payload->'session_hash'='null'::jsonb AND payload->'request_email'='null'::jsonb
          AND payload->'replacement_hash'='null'::jsonb
          AND payload::text NOT LIKE '%@demo.test%' AS redacted
          FROM platform_audit_chain WHERE org_id=${tenant} AND kind='platform_activation_reissues'`;
        assert(protectedPayload?.redacted);
        const [ok] = await tx`SELECT platform_verify_audit(${tenant}) AS proof`;
        assert(ok?.proof.verified && ok.proof.unsignedRecords === 1);
        for (const change of [
          (save: postgres.TransactionSql) =>
            save`UPDATE platform_audit_chain SET payload='{}'::jsonb WHERE position=1`,
          (save: postgres.TransactionSql) =>
            save`DELETE FROM platform_audit_chain WHERE position=1`,
          (save: postgres.TransactionSql) =>
            save`UPDATE platform_audit_heads SET last_mac='altered' WHERE org_id=${tenant}`,
        ]) {
          await tx`SAVEPOINT audit_case`;
          await change(tx);
          const [bad] =
            await tx`SELECT platform_verify_audit(${tenant}) AS proof`;
          assert.equal(bad?.proof.verified, false);
          await tx`ROLLBACK TO SAVEPOINT audit_case`;
          await tx`RELEASE SAVEPOINT audit_case`;
        }
        await tx`INSERT INTO activity(org_id,id,encounter_id,actor_id,action,created_at)
          SELECT ${tenant},'signed-'||entry,'enc','super-a','synthetic.bound',${iso()} FROM generate_series(1,9998) entry`;
        const [bounded] =
          await tx`SELECT platform_verify_audit(${tenant}) AS proof`;
        assert(
          bounded?.proof.verified &&
            bounded.proof.signedRecords === 10000 &&
            bounded.proof.unsignedRecords === 1,
        );
        await tx`INSERT INTO activity(org_id,id,encounter_id,actor_id,action,created_at)
          VALUES(${tenant},'over-bound','enc','super-a','synthetic.bound',${iso()})`;
      });
      await assert.rejects(
        inspectAudit(tenant),
        /Audit verification batch limit/,
      );
      console.log(
        "audit boundary: 10000 cryptographically verified; 10001 rejected",
      );
    });
  } finally {
    await Promise.all([first.end(), second.end(), owner.end()]);
  }
}
