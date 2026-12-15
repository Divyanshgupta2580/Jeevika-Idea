import { Hono, type Context } from "hono";
import { bodyLimit } from "hono/body-limit";
import { HTTPException } from "hono/http-exception";
import { organizationInput, organizationActivation, organizationActivationReissue } from "../../../../packages/shared/platform-operations";
import { generateRecoveryCodes, normalizeRecoveryCode, verifyTotpCode } from "../../auth-crypto";
import { incrementAuthLimit } from "../../auth-rate";
import type { IntegrationContext } from "../../context";
import { tenantDb } from "../../database";
import { equalHash, newToken, passwordHash, tokenHash } from "../../security";
import { staffAccess, staffBody } from "../../staff-access";
import { clinicalOriginAllowed, hasActiveStepUp } from "../../staff-session";
import { sealTotpSecret } from "../../totp-storage";

const denied = () => new HTTPException(403, { message: "Initial administrator activation could not be verified" });
const digest = (grant: string) => tokenHash("platform-admin-activation:" + grant);
export const platformRouter = new Hono<IntegrationContext>();

async function operationProof(key: string | undefined, fields: string[]) {
  if (!key || !/^[a-f0-9]{64}$/.test(key))
    throw new HTTPException(503, { message: "Platform operation signing is unavailable" });
  const bytes = Uint8Array.from(key.match(/.{2}/g) ?? [], byte => Number.parseInt(byte, 16));
  const hmac = await crypto.subtle.importKey("raw", bytes, { name: "HMAC", hash: "SHA-256" }, false, ["sign"]);
  const signature = await crypto.subtle.sign("HMAC", hmac, new TextEncoder().encode(JSON.stringify(fields)));
  return Array.from(new Uint8Array(signature), byte => byte.toString(16).padStart(2, "0")).join("");
}

function requireProvisioningStepUp(c: Context<IntegrationContext>) {
  if (!c.env.PLATFORM_STAGING_OPERATIONS || c.env.ENFORCE_PRIVILEGED_MFA !== "true") throw new HTTPException(503);
  const session = c.get("staffSessionAuth");
  if (!session || !hasActiveStepUp(session) ||
      !(session.amr.includes("totp") || (session.amr.includes("passkey") && session.amr.includes("uv"))))
    throw new HTTPException(403, { message: "Recent authenticator or verified passkey required" });
  return session;
}

platformRouter.post("/auth/login", (c) => c.json({ error: "Use the verified staff sign-in" }, 410));

platformRouter.get("/organizations", staffAccess("SUPER_ADMIN"), async (c) => {
  if (!c.env.PLATFORM_STAGING_OPERATIONS) throw new HTTPException(503);
  const p = c.get("principal");
  const { results } = await tenantDb({ db: c.env.DB, orgId: p.orgId }).statement(
    `SELECT slug AS id,slug,name,admin_name AS adminName,created_at
     FROM platform_organizations WHERE org_id=:org ORDER BY created_at DESC,slug LIMIT 100`,
  ).all();
  return c.json({ organizations: results });
});

platformRouter.post("/organizations", staffAccess("SUPER_ADMIN"), async (c) => {
  const session = requireProvisioningStepUp(c);
  const p = c.get("principal");
  const input = await staffBody(c.req.raw, organizationInput);
  const db = tenantDb({ db: c.env.DB, orgId: p.orgId });
  if (!await incrementAuthLimit(db, "platform-onboard", p.userId, 5, 60_000)) throw new HTTPException(429);
  const salt = crypto.randomUUID();
  const grant = newToken();
  const now = new Date().toISOString();
  const initialHash = await passwordHash(input.password,salt);
  const activationHash = await digest(grant);
  const fields = [input.slug,input.name,input.adminEmail,input.adminName,p.userId,now,session.tokenHash,salt,initialHash,activationHash];
  const proof = await operationProof(c.env.PLATFORM_OPERATION_KEY,["platform-provision-v1",p.orgId,...fields]);
  try {
    const organization = await db.statement(
      `INSERT INTO platform_organizations(org_id,slug,name,admin_email,admin_name,created_by,created_at,session_hash,initial_salt,initial_hash,activation_hash)
       VALUES(:org,?,?,?,?,?,?,?,?,?,?) RETURNING slug AS id,name`,
      input.slug,input.name,input.adminEmail,input.adminName,p.userId,now,`${session.tokenHash}.${proof}`,salt,initialHash,activationHash,
    ).first();
    if (!organization) throw new HTTPException(409);
    return c.json({ organization, grant, expiresInSeconds: 600 }, 201);
  } catch (error) {
    // PostgreSQL constraint violations are normalized by the database adapter.
    if (error instanceof HTTPException) throw error;
    if (error instanceof Error && /23505|unique|Organization unavailable/i.test(error.message))
      throw new HTTPException(409, { message: "Organization identifier unavailable" });
    if (error instanceof Error && /42501|Provisioning denied/i.test(error.message)) throw new HTTPException(403);
    throw error;
  }
});

platformRouter.post("/organizations/activation/reissue", staffAccess("SUPER_ADMIN"), async (c) => {
  const session = requireProvisioningStepUp(c);
  const p = c.get("principal");
  const input = await staffBody(c.req.raw, organizationActivationReissue);
  const db = tenantDb({ db: c.env.DB, orgId: p.orgId });
  if (!await incrementAuthLimit(db, "platform-activation-reissue", p.userId, 5, 60_000)) throw new HTTPException(429);
  const grant = newToken();
  const eventId = crypto.randomUUID();
  const issuedAt = new Date().toISOString();
  const replacementHash = await digest(grant);
  const fields = [eventId,input.slug,p.userId,session.tokenHash,input.email,replacementHash,issuedAt];
  const proof = await operationProof(c.env.PLATFORM_OPERATION_KEY,["platform-reissue-v1",p.orgId,...fields]);
  try {
    // This insert only commits if the database rotates the grant and signs the audit event.
    const replaced = await db.statement(
      `INSERT INTO platform_activation_reissues
        (org_id,id,slug,created_by,session_hash,request_email,replacement_hash,created_at)
       VALUES(:org,?,?,?,?,?,?,?) RETURNING expires_at AS "expiresAt"`,
      eventId,input.slug,p.userId,`${session.tokenHash}.${proof}`,input.email,replacementHash,issuedAt,
    ).first<{ expiresAt: string }>();
    if (!replaced) throw new HTTPException(503);
    return c.json({ orgId: input.slug, grant, expiresAt: replaced.expiresAt }, 201);
  } catch (error) {
    if (!(error instanceof Error)) throw error;
    if (error.message === "PostgreSQL operation failed (P0002)")
      throw new HTTPException(404, { message: "Organization or initial administrator unavailable" });
    if (error.message === "PostgreSQL operation failed (42501)") throw new HTTPException(403);
    if (error.message === "ACTIVATION_UNAVAILABLE")
      throw new HTTPException(409, { message: "Initial administrator is no longer eligible for first-time activation" });
    if (error.message === "PostgreSQL operation failed (55P03)")
      throw new HTTPException(409, { message: "Activation changed concurrently. Retry reissue." });
    throw error;
  }
});

platformRouter.post("/organizations/activate", bodyLimit({ maxSize: 4096 }), async (c) => {
  if (!c.env.PLATFORM_STAGING_OPERATIONS || c.env.ENFORCE_PRIVILEGED_MFA !== "true") throw new HTTPException(503);
  if (!clinicalOriginAllowed(c.req.raw,c.env)) throw denied();
  const input = await staffBody(c.req.raw, organizationActivation);
  const db = tenantDb({ db:c.env.DB,orgId:input.orgId });
  if (!await incrementAuthLimit(db,"platform-admin-activate",input.email,5,60_000)) throw new HTTPException(429);
  const hash = await digest(input.grant);
  const candidate = await db.statement(
    `SELECT u.id,u.password_hash,u.password_salt FROM platform_admin_activations g
     JOIN users u ON u.org_id=g.org_id AND u.id=g.user_id
     WHERE g.org_id=:org AND g.grant_hash=? AND g.consumed_at IS NULL AND g.expires_at>?
       AND u.role='HOSPITAL_ADMIN' AND u.id='initial-admin' AND u.email=?
       AND NOT EXISTS (SELECT 1 FROM staff_mfa_factors f WHERE f.org_id=u.org_id AND f.user_id=u.id)`,
    hash,new Date().toISOString(),input.email,
  ).first<{id:string;password_hash:string;password_salt:string}>();
  if (!candidate || !equalHash(await passwordHash(input.password,candidate.password_salt),candidate.password_hash)) throw denied();
  const check = await verifyTotpCode(input.secret,input.code,Date.now(),-1);
  if (!check.valid || check.matchedStep===null) throw denied();
  const sealed = await sealTotpSecret(c.env,input.orgId,candidate.id,input.secret);
  const recoveryCodes = generateRecoveryCodes(8);
  const hashes = await Promise.all(recoveryCodes.map(code=>tokenHash("mfa-recovery:"+normalizeRecoveryCode(code))));
  const now = new Date().toISOString();
  const [claimed,enrolled] = await db.batch([
    db.statement(
      `UPDATE platform_admin_activations SET consumed_at=? WHERE org_id=:org AND user_id=?
       AND grant_hash=? AND expires_at>? AND consumed_at IS NULL
       AND EXISTS (SELECT 1 FROM users u WHERE u.org_id=platform_admin_activations.org_id
         AND u.id=platform_admin_activations.user_id AND u.role='HOSPITAL_ADMIN' AND u.email=? AND u.password_hash=?)`,
      now,candidate.id,hash,now,input.email,candidate.password_hash,
    ),
    db.statement(
      `INSERT INTO staff_mfa_factors(org_id,user_id,method,secret_b32,verified,last_step,recovery_hashes_json,created_at,verified_at)
       SELECT :org,?,'totp',?,1,?,?,?,? WHERE changes()=1`,
      candidate.id,sealed,check.matchedStep,JSON.stringify(hashes),now,now,
    ),
  ]).catch((error: unknown) => {
    if (error instanceof Error && ["UNIQUE constraint failed","PLATFORM_ACTIVATION_INCOMPLETE"].includes(error.message))
      throw denied();
    throw error;
  });
  if (claimed?.meta.changes!==1 || enrolled?.meta.changes!==1) throw denied();
  return c.json({ verified:true,recoveryCodes });
});

platformRouter.get("/audit/verify", staffAccess("SUPER_ADMIN"), async (c) => {
  if (!c.env.PLATFORM_STAGING_OPERATIONS) return c.json({ error:"Cryptographic audit verification is unavailable" },501);
  const p = c.get("principal");
  const row = await tenantDb({db:c.env.DB,orgId:p.orgId}).statement(
    "WITH tenant AS (SELECT :org AS org_id) SELECT platform_verify_audit(tenant.org_id) AS result FROM tenant",
  ).first<{result:{verified:boolean;signedRecords:number;unsignedRecords:number;algorithm:string}}>();
  if (!row) throw new HTTPException(503);
  return c.json(row.result);
});
