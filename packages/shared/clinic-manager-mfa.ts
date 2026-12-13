import { z } from "zod";

const email = z.email().trim().toLowerCase().max(254);
const grant = z
  .string()
  .length(72)
  .regex(/^[a-f0-9-]+$/);

export const clinicManagerGrantInput = z.strictObject({
  clinicId: z.uuid(),
  email,
});
export const clinicManagerGrantOutput = z.strictObject({
  grant,
  expiresAt: z.iso.datetime(),
});
export const clinicManagerEnrollmentInput = z.strictObject({
  orgId: z.string().regex(/^[a-z0-9-]{1,80}$/),
  email,
  password: z.string().min(1).max(200),
  grant,
  secret: z.string().regex(/^[A-Z2-7]{32}$/),
  code: z.string().regex(/^\d{6}$/),
});
export const clinicManagerEnrollmentOutput = z.strictObject({
  verified: z.literal(true),
  recoveryCodes: z.array(z.string()).length(8),
});
