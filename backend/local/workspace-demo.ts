import { z } from "zod";
import { demoPatientIdentity } from "../../packages/shared/patient-experience";
import type { Env } from "../src/context";
import { tenantDb } from "../src/database";
import { app } from "../src/index";
import { clinicalDay } from "../src/modules/dispensing/prescription-review";
import { demoPassword } from "./seed";

const tokenReply = z.object({ token: z.string() });
const idReply = z.object({ id: z.uuid() });
const quoteReply = z.object({ checkedAt: z.string(), approval: z.string() });
const receiptQueue = z.object({
  lines: z.array(z.object({ orderId: z.string(), lineId: z.string() })),
});
const command = "/clinical/command";
const pharmacy = "/clinical/pharmacy";
const procurement = "/clinical/procurement";

/** Populate an isolated, disposable local workspace through the normal APIs. */
export async function seedWorkspaceDemo(env: Env) {
  if (env.ENVIRONMENT !== "test" || env.LOCAL_WORKSPACE_DEMO !== "true") {
    throw new Error("Workspace demo fixtures require the isolated local demo profile");
  }

  async function call(path: string, status: number, token?: string, body?: object, method = body ? "POST" : "GET", bindings = env) {
    const headers = new Headers({ "Content-Type": "application/json" });
    if (token) headers.set("Authorization", `Bearer ${token}`);
    if (body) headers.set("Idempotency-Key", crypto.randomUUID());
    const reply = await app.request(`http://127.0.0.1/api/v1${path}`, {
      method, headers, body: body ? JSON.stringify(body) : undefined,
    }, bindings);
    if (reply.status !== status) {
      const failure = z.object({ error: z.union([z.string().max(200), z.object({ message: z.string().max(200) })]).optional(), message: z.string().max(200).optional() })
        .safeParse(await reply.json().catch(() => null));
      const detail = failure.success && (typeof failure.data.error === "string" ? failure.data.error : failure.data.error?.message ?? failure.data.message);
      throw new Error(`Demo seed returned ${reply.status} for ${method} ${path}; expected ${status}${detail ? ` (${detail})` : ""}`);
    }
    return reply.json();
  }

  async function login(handle: string, bindings = env) {
    return tokenReply.parse(await call("/auth/login", 200, undefined, {
      orgId: "demo", email: `${handle}@demo.test`, password: demoPassword,
    }, "POST", bindings)).token;
  }

  const [admin, doctor, nurse, cashier, eastDoctor] = await Promise.all(
    [login("admin"), login("doctor"), login("nurse"), login("cashier"), login("east-doctor")],
  );
  const db = tenantDb({ db: env.DB, orgId: "demo" });
  await db.statement("UPDATE clinics SET name='Demo ' || name WHERE org_id=:org").run();
  await call(`${command}/hq/organization`, 201, admin, {
    name: "Demo Hospital Network", slug: "demo-hospital-network",
    adminEmail: "admin@demo.test", brandingColor: "#087466",
  });

  const ward = "/clinical/ipd";
  const casualty = "/clinical/casualty";
  async function location(path: string, token: string, room: string, label: string) {
    return idReply.parse(await call(`${path}/locations`, 201, token, { room, label })).id;
  }
  const northBed = await location(ward, doctor, "Demo General Ward", "Bed 01");
  await location(ward, doctor, "Demo General Ward", "Bed 02");
  await location(ward, doctor, "Demo Recovery Ward", "Bed 01");
  await location(ward, eastDoctor, "Demo East Ward", "Bed 01");
  await location(ward, eastDoctor, "Demo East Ward", "Bed 02");
  await location(casualty, nurse, "Demo Emergency Unit", "Bay 01");
  await location(casualty, nurse, "Demo Emergency Unit", "Bay 02");

  async function encounter(label: string, reviewed = false, emergency = false) {
    const entry = idReply.parse(await call("/encounters", 201, doctor, {
      patient: { name: `Demo patient ${label}`, birthDate: "1990-01-01", gender: "unknown", language: "en-IN" },
      chiefComplaint: emergency ? "Synthetic triage example" : "Synthetic routine visit",
      answers: { chestPain: emergency ? "yes" : "no", breathless: "no", fainting: "no" },
      careConsent: true, synthetic: true,
    }));
    if (reviewed) await call(`/encounters/${entry.id}/review`, 200, doctor, { note: "Synthetic clinician review for demonstration" });
    return entry.id;
  }

  const admitted = await encounter("01", true);
  await call(`${ward}/admissions`, 201, doctor, {
    encounterId: admitted, locationId: northBed, doctorId: "doctor", reason: "Demo inpatient observation",
  });
  await encounter("02", true);
  await encounter("03");
  await encounter("04", false, true);

  const day = clinicalDay();
  const expiry = new Date(`${day}T00:00:00Z`);
  expiry.setUTCDate(expiry.getUTCDate() + 180);
  const skuId = "demo-tablet";
  const pricePaise = 2500;
  await call(`${pharmacy}/catalog`, 201, admin, {
    id: skuId, brand: "Demo Tablet", salt: "Synthetic compound", strengthMg: 10,
    form: "tablet", nti: false, scheduleH: false, gstBps: 500,
  });
  async function order(units: number) {
    const { id } = idReply.parse(await call(`${procurement}/orders`, 201, admin, {
      supplierReference: "Demo Medical Supplies", lines: [{ skuId, units, costPaise: 900, pricePaise }],
    }));
    await call(`${procurement}/orders/${id}/issue`, 200, admin, {});
    return id;
  }
  const receivedOrder = await order(120);
  const { lines } = receiptQueue.parse(await call(`${procurement}/grn`, 200, cashier));
  const line = lines.find((row) => row.orderId === receivedOrder);
  if (!line) throw new Error("Demo procurement line was not available for receiving");
  await call(`${procurement}/grn`, 201, cashier, {
    orderId: line.orderId, lineId: line.lineId, batchNo: "DEMO-LOT-01",
    expiry: expiry.toISOString().slice(0, 10), received: 120, damaged: 0, invoice: "DEMO-INV-01",
  });
  await order(40);

  async function demoPatientSession(purpose: "kiosk" | "home") {
    const { id, demoCode } = z.object({ id: z.string(), demoCode: z.string() }).parse(
      await call("/auth/patient/otp/start", 201, undefined, {
        method: "mobile", identifier: demoPatientIdentity.mobile, purpose,
      }),
    );
    return call("/auth/patient/otp/verify", 200, undefined, { id, code: demoCode, purpose });
  }
  const identity = z.object({ verifiedIdentityId: z.string() }).parse(await demoPatientSession("kiosk"));
  const intake = tokenReply.parse(await call("/kiosk/intake", 201, undefined, {
    verifiedIdentityId: identity.verifiedIdentityId, locale: "en", intent: "intake",
    complaint: "fever", ageGroup: "adult",
    answers: { chestPain: "no", breathless: "no", fainting: "no", fever: "no", cough: "no", fatigue: "no", thirst: "no" },
    consent: { care: true, pharmacy: true, remote: true, research: false, guardian: false },
  }));
  const visits = z.object({ encounters: z.array(idReply.extend({ tokenNumber: z.string().optional() })) })
    .parse(await call("/encounters", 200, doctor));
  const visit = visits.encounters.find(({ tokenNumber }) => tokenNumber === intake.token);
  if (!visit) throw new Error("Demo kiosk encounter did not reach the clinic queue");
  await call(`/encounters/${visit.id}/review`, 200, doctor, { note: "Synthetic clinician review for demonstration" });
  const home = tokenReply.parse(await demoPatientSession("home"));
  await call("/home/companion/check-in", 201, home.token, {
    recovery: "same", medication: "not-applicable", distress: false, systolic: 121,
  });

  const pending = await encounter("05", true);
  for (const [encounterId, complete] of [[visit.id, true], [pending, false]] as const) {
    const draft = {
      encounterId, note: "Synthetic pharmacy example",
      allergiesReviewed: true, pharmacyConsentConfirmed: true, allergies: [],
      lines: [{ skuId, units: 2, courseEnd: day, directions: "Demo record only", allowEquivalent: false }],
    };
    const quote = quoteReply.parse(await call(`${pharmacy}/prescriptions/quote`, 200, doctor, draft));
    const { id } = idReply.parse(await call(`${pharmacy}/prescriptions`, 201, doctor, { draft, ...quote }));
    if (complete) {
      await call(`${pharmacy}/checkout`, 201, cashier, {
        prescriptionId: id, expectedTotalPaise: pricePaise * 2, cashReceived: true, taxMode: "intra",
      });
    }
  }

  await call(`${command}/expenses`, 201, admin, {
    clinic_id: "north", category: "Supplies", amount_paise: 1000, tax_bps: 0,
    description: "Demo consumables", expense_type: "ONE_TIME", expense_date: day,
  });
  await call(`${command}/equipment`, 201, admin, {
    clinic_id: "north", name: "Demo vital-signs monitor", category: "MACHINES",
    quantity: 2, purchase_cost_paise: 800000, purchase_date: day,
  });
  const shift = idReply.parse(await call(`${command}/roster/north/shifts`, 201, admin, {
    name: "Demo morning shift", start_time: "08:00", end_time: "16:00", grace_minutes: 15, late_cutoff_minutes: 30,
  }));
  for (const handle of ["doctor", "nurse"]) {
    await call(`${command}/roster/north/staff/${handle}/shift`, 200, admin, { shiftId: shift.id }, "PUT");
  }

  // The startup caller may run the existing local checks. The hospital admin
  // account still receives its normal read-only access when the server starts.
  const platform = { ...env, PLATFORM_SUPER_ADMINS: "demo/admin" };
  const simulator = await login("admin", platform);
  await call("/maritime/mesh/audit-all", 201, simulator, { mode: "simulation" }, "POST", platform);
  await call("/prune/firewall/simulate-injection", 200, simulator, {}, "POST", platform);
  await call("/auth/logout", 200, simulator, undefined, "POST", platform);
}
