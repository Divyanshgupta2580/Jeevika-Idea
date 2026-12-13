import { z } from "zod";

const slug = z
  .string()
  .min(3)
  .max(60)
  .regex(/^[a-z0-9]+(?:-[a-z0-9]+)*$/);
const email = z
  .email()
  .trim()
  .toLowerCase()
  .max(160)
  .refine((value) => value.endsWith("@demo.test"));
const password = z.string().min(12).max(128);
const grant = z
  .string()
  .length(72)
  .regex(/^[a-f0-9-]+$/);

export const organizationInput = z.strictObject({
  name: z.string().trim().min(1).max(160),
  slug,
  adminEmail: email,
  adminName: z.string().trim().min(1).max(160),
  password,
});
export const organizationList = z.object({
  organizations: z.array(
    z.object({
      id: slug,
      slug,
      name: z.string(),
      adminName: z.string(),
      created_at: z.iso.datetime(),
    }),
  ),
});
export const organizationCreated = z.object({
  organization: z.object({ id: slug, name: z.string() }),
  grant,
  expiresInSeconds: z.literal(600),
});
export const organizationActivation = z.strictObject({
  orgId: slug,
  email,
  password,
  grant,
  secret: z.string().regex(/^[A-Z2-7]{32}$/),
  code: z.string().regex(/^\d{6}$/),
});
export const organizationActivationReissue = z.strictObject({ slug, email });
export const organizationActivationReplacement = z.strictObject({
  orgId: slug,
  grant,
  expiresAt: z.iso.datetime(),
});
export const auditVerification = z.object({
  verified: z.boolean(),
  signedRecords: z.number().int().nonnegative(),
  unsignedRecords: z.number().int().nonnegative(),
  algorithm: z.literal("HMAC-SHA-256"),
});
