import { Hono } from "hono";
import { bodyLimit } from "hono/body-limit";
import { HTTPException } from "hono/http-exception";
import { clinicManagerEnrollmentInput, clinicManagerGrantInput } from "../../../packages/shared/clinic-manager-mfa";
import { generateRecoveryCodes, normalizeRecoveryCode, verifyTotpCode } from "../auth-crypto";
import { incrementAuthLimit } from "../auth-rate";
import type { IntegrationContext } from "../context";
import { tenantDb } from "../database";
import { equalHash, newToken, passwordHash, tokenHash } from "../security";
import { staffAccess, staffBody } from "../staff-access";
import { clinicalOriginAllowed, hasActiveStepUp } from "../staff-session";
import { sealTotpSecret } from "../totp-storage";

const unavailable = () => new HTTPException(403, { message: "Clinic manager enrollment verification failed" });
const grantDigest = (grant: string) => tokenHash(`clinic-manager-mfa:${grant}`);
const eligible = `FROM users u
  JOIN staff_clinic_roles r ON r.org_id=u.org_id AND r.clinic_id=u.clinic_id AND r.user_id=u.id
  JOIN command_clinic_details d ON d.org_id=u.org_id AND d.clinic_id=u.clinic_id
  WHERE r.role='CLINIC_ADMIN' AND u.role='CASHIER'
    AND d.status='active' AND d.manager_email=u.email
    AND NOT EXISTS (SELECT 1 FROM staff_mfa_factors f WHERE f.org_id=u.org_id AND f.user_id=u.id AND f.verified=1)`;

export const clinicManagerMfaRouter = new Hono<IntegrationContext>();

clinicManagerMfaRouter.post("/grants", staffAccess("HOSPITAL_ADMIN"), async (c) => {
  const p = c.get("principal");
  const session = c.get("staffSessionAuth");
  if (c.env.ENFORCE_PRIVILEGED_MFA !== "true") throw unavailable();
  if (!session || !hasActiveStepUp(session) ||
      !(session.amr.includes("totp") || (session.amr.includes("passkey") && session.amr.includes("uv")))) {
    throw new HTTPException(403, { message: "Recent authenticator or verified passkey required" });
  }
  const input = await staffBody(c.req.raw, clinicManagerGrantInput);
  const db = tenantDb({ db: c.env.DB, orgId: p.orgId });
  if (!(await incrementAuthLimit(db, "clinic-manager-mfa-issue", p.userId, 10, 60_000))) {
    throw new HTTPException(429, { message: "Too many enrollment approvals" });
  }
  const grant = newToken();
  const hash = await grantDigest(grant);
  const now = new Date();
  const issuedAt = now.toISOString();
  const expiresAt = new Date(now.getTime() + 10 * 60_000).toISOString();
  const row = await db.statement(
    `INSERT INTO clinic_manager_mfa_grants(org_id,clinic_id,manager_id,issued_by,grant_hash,issued_at,expires_at)
     SELECT u.org_id,u.clinic_id,u.id,?,?,?,? ${eligible} AND u.org_id=:org AND u.clinic_id=? AND u.email=?
       AND EXISTS (SELECT 1 FROM sessions s JOIN users i ON i.org_id=s.org_id AND i.id=s.user_id
         WHERE s.org_id=u.org_id AND i.id=? AND i.role='HOSPITAL_ADMIN' AND s.token_hash=?
           AND s.expires_at>? AND s.step_up_until>?)
     ON CONFLICT(org_id,manager_id) DO UPDATE SET
       issued_by=excluded.issued_by,grant_hash=excluded.grant_hash,issued_at=excluded.issued_at,expires_at=excluded.expires_at
     WHERE clinic_manager_mfa_grants.consumed_at IS NULL AND clinic_manager_mfa_grants.clinic_id=excluded.clinic_id
     RETURNING manager_id AS id`,
    p.userId, hash, issuedAt, expiresAt, input.clinicId, input.email,
    p.userId, session.tokenHash, issuedAt, issuedAt,
  ).first();
  if (!row) throw new HTTPException(404, { message: "Clinic manager is unavailable for first enrollment" });
  return c.json({ grant, expiresAt }, 201);
});

clinicManagerMfaRouter.post("/enroll", bodyLimit({ maxSize: 4096 }), async (c) => {
  if (c.env.ENFORCE_PRIVILEGED_MFA !== "true" || !clinicalOriginAllowed(c.req.raw, c.env)) throw unavailable();
  const input = await staffBody(c.req.raw, clinicManagerEnrollmentInput);
  const db = tenantDb({ db: c.env.DB, orgId: input.orgId });
  if (!(await incrementAuthLimit(db, "clinic-manager-mfa-enroll", input.email, 5, 60_000))) {
    throw new HTTPException(429, { message: "Too many enrollment attempts" });
  }
  const hash = await grantDigest(input.grant);
  const candidate = await db.statement(
    `SELECT u.id,u.clinic_id,u.password_salt,u.password_hash ${eligible} AND u.org_id=:org AND u.email=?
       AND EXISTS (SELECT 1 FROM clinic_manager_mfa_grants g
         WHERE g.org_id=u.org_id AND g.clinic_id=u.clinic_id AND g.manager_id=u.id
           AND g.grant_hash=? AND g.consumed_at IS NULL AND g.expires_at>?)`,
    input.email, hash, new Date().toISOString(),
  ).first<{ id: string; clinic_id: string; password_salt: string; password_hash: string }>();
  const attemptedPassword = await passwordHash(input.password, candidate?.password_salt ?? "unknown-manager-enrollment");
  if (!candidate || !equalHash(attemptedPassword, candidate.password_hash)) throw unavailable();
  const totp = await verifyTotpCode(input.secret, input.code, Date.now(), -1);
  if (!totp.valid || totp.matchedStep === null) throw unavailable();

  const secret = await sealTotpSecret(c.env, input.orgId, candidate.id, input.secret);
  const recoveryCodes = generateRecoveryCodes(8);
  const recoveryHashes = await Promise.all(
    recoveryCodes.map((code) => tokenHash(`mfa-recovery:${normalizeRecoveryCode(code)}`)),
  );
  const at = new Date().toISOString();
  const [claimed, enrolled] = await db.batch([
    db.statement(
      `UPDATE clinic_manager_mfa_grants SET consumed_at=?
       WHERE org_id=:org AND clinic_id=? AND manager_id=? AND grant_hash=? AND consumed_at IS NULL AND expires_at>?
         AND EXISTS (SELECT 1 ${eligible} AND u.org_id=clinic_manager_mfa_grants.org_id
           AND u.id=? AND u.clinic_id=? AND u.email=? AND u.password_hash=?)`,
      at, candidate.clinic_id, candidate.id, hash, at,
      candidate.id, candidate.clinic_id, input.email, attemptedPassword,
    ),
    db.statement(
      `INSERT INTO staff_mfa_factors(org_id,user_id,method,secret_b32,verified,last_step,recovery_hashes_json,created_at,verified_at)
       SELECT :org,?,'totp',?,1,?,?,?,? WHERE changes()=1
       ON CONFLICT(org_id,user_id) DO UPDATE SET
         secret_b32=excluded.secret_b32,verified=1,last_step=excluded.last_step,
         recovery_hashes_json=excluded.recovery_hashes_json,created_at=excluded.created_at,verified_at=excluded.verified_at
       WHERE staff_mfa_factors.verified=0`,
      candidate.id, secret, totp.matchedStep, JSON.stringify(recoveryHashes), at, at,
    ),
    db.statement(
      "DELETE FROM sessions WHERE org_id=:org AND user_id=? AND changes()=1",
      candidate.id,
    ),
  ]);
  if (claimed?.meta.changes !== 1 || enrolled?.meta.changes !== 1) throw unavailable();
  return c.json({ verified: true, recoveryCodes });
});
