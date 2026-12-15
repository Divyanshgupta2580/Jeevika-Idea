import { expect, it } from "vitest";
import { seedWorkspaceDemo } from "../backend/local/workspace-demo";
import {
  type CareBoardData,
  computeIpdMetrics,
} from "../frontend/website/src/features/care/careMetrics";
import { phase4Fixture } from "./phase4-fixture";

it("fills the isolated demo workspace through its scoped workflows and keeps administrative access read-only", async () => {
  const { db, login, request } = await phase4Fixture();
  const demo = {
    LOCAL_WORKSPACE_DEMO: "true",
    PLATFORM_SUPER_ADMINS: "",
  } as const;
  try {
    await expect(
      seedWorkspaceDemo({ ...demo, ENVIRONMENT: "production", DB: db }),
    ).rejects.toThrow("isolated local demo profile");
    await seedWorkspaceDemo({ ...demo, ENVIRONMENT: "test", DB: db });

    const admin = (await login("admin")).token;
    const other = (await login("admin", "other-org")).token;
    const doctor = (await login("doctor")).token;
    const eastDoctor = (await login("east-doctor")).token;
    const cashier = (await login("cashier")).token;
    const get = async <T = unknown>(path: string, token = admin) => {
      const response = await request(path, { token, bindings: demo });
      expect(response.status, path).toBe(200);
      return response.json() as Promise<T>;
    };
    const board = await get<CareBoardData>("/clinical/ipd/board");
    expect(board).toMatchObject({
      locations: expect.arrayContaining([
        expect.objectContaining({ room: "Demo General Ward", occupied: 1 }),
      ]),
      demoAdmissions: { eligible: 5, reviewed: 3 },
      admissions: [],
      encounters: [],
      doctors: [],
    });
    expect(computeIpdMetrics(board, undefined, "HOSPITAL_ADMIN")).toMatchObject(
      {
        bedsAvailable: { value: 2 },
        occupiedWards: { value: 1 },
        awaitingAdmission: { value: 3 },
        admissionRequests: { eligibleEncounters: 5 },
      },
    );
    expect(await get("/clinical/ipd/board", doctor)).toMatchObject({
      admissions: [expect.objectContaining({ name: "Demo patient 01" })],
    });
    expect(await get("/clinical/ipd/board", eastDoctor)).toMatchObject({
      locations: expect.arrayContaining([
        expect.objectContaining({ room: "Demo East Ward" }),
      ]),
      demoAdmissions: { eligible: 0, reviewed: 0 },
      admissions: [],
    });
    expect(await get("/clinical/ipd/board", other)).toEqual({
      locations: [],
      admissions: [],
      encounters: [],
      doctors: [],
    });
    const normal = await request("/clinical/ipd/board", {
      token: admin,
      bindings: { PLATFORM_SUPER_ADMINS: "" },
    });
    expect(await normal.json()).not.toHaveProperty("demoAdmissions");
    expect(
      (
        await request("/clinical/ipd/admissions", {
          token: admin,
          method: "POST",
          body: {},
          bindings: demo,
        })
      ).status,
    ).toBe(403);

    const hq = "/clinical/command/hq";
    expect(await get(`${hq}/fleet`)).toMatchObject({
      organization: { name: "Demo Hospital Network" },
      clinics: expect.arrayContaining([
        expect.objectContaining({ name: "Demo North Clinic" }),
      ]),
    });
    expect(await get(`${hq}/stock`)).toMatchObject({
      batches: [
        expect.objectContaining({ batchNo: "DEMO-LOT-01", quantity: 118 }),
      ],
    });
    const finance = await get<{ debitPaise: number; creditPaise: number }>(
      `${hq}/finance?period=all`,
    );
    expect(finance.debitPaise).toBe(finance.creditPaise);
    expect(finance.debitPaise).toBeGreaterThan(0);
    expect(await get("/clinical/procurement/grn", cashier)).toMatchObject({
      lines: [expect.objectContaining({ orderId: expect.any(String) })],
    });
    expect(await get("/clinical/command/expenses")).toMatchObject({
      items: [expect.objectContaining({ description: "Demo consumables" })],
    });
    expect(await get("/clinical/command/equipment")).toMatchObject({
      items: [expect.objectContaining({ name: "Demo vital-signs monitor" })],
    });
    expect(await get("/clinical/command/roster/north")).toMatchObject({
      shifts: [expect.objectContaining({ name: "Demo morning shift" })],
    });
    expect(await get("/maritime/status")).toMatchObject({
      status: "UNAVAILABLE",
      agents: expect.arrayContaining([
        expect.objectContaining({
          simulation: expect.objectContaining({ runs: 1 }),
        }),
      ]),
    });
    expect(await get("/prune/status")).toMatchObject({
      configured: false,
      upstreamRequests: 0,
    });
    expect(
      (
        await request("/maritime/mesh/audit-all", {
          token: admin,
          method: "POST",
          body: { mode: "simulation" },
          bindings: demo,
        })
      ).status,
    ).toBe(403);
    expect(db.raw.prepare("PRAGMA foreign_key_check").all()).toEqual([]);
  } finally {
    db.close();
  }
});
