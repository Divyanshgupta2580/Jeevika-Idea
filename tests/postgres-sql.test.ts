import { describe, expect, it } from "vitest";
import { tenantDb } from "../backend/src/database";
import { PostgresDatabase } from "../backend/src/postgres-database";
import { postgresSql } from "../backend/src/postgres-sql";

describe("PostgreSQL staging SQL", () => {
  it("preserves literals while binding scope, identifiers, and null predicates", () => {
    const query = postgresSql(
      "SELECT e.id AS encounterId, '?' FROM encounters e WHERE e.org_id=? AND (? IS NULL OR e.id=?)",
    );
    expect(query.sql).toBe(
      `SELECT e.id AS "encounterId", '?' FROM encounters e WHERE e.org_id=$1 AND ($2::text IS NULL OR e.id=$3)`,
    );
    expect(query.parameters).toBe(3);
    expect(query.mutating).toBe(false);
  });

  it("uses a separate bound parameter for the previous batch row count", () => {
    const query = postgresSql(
      "UPDATE sessions SET last_seen_at=? WHERE org_id=? AND changes()=1",
    );
    expect(query.sql).toBe(
      "UPDATE sessions SET last_seen_at=$1 WHERE org_id=$2 AND $3::bigint=1",
    );
    expect(query.parameters).toBe(2);
    expect(query.previousChanges).toBe(true);
    expect(query.mutating).toBe(true);
  });

  it("removes only the SQLite planner hint outside quoted content", () => {
    const query = postgresSql(
      "SELECT 'INDEXED BY text' FROM kiosk_intakes INDEXED BY kiosk_patient_encounter WHERE org_id=?",
    );
    expect(query.sql.replace(/\s+/g, " ")).toBe(
      "SELECT 'INDEXED BY text' FROM kiosk_intakes WHERE org_id=$1",
    );
  });

  it("binds JSON as text before parsing it as PostgreSQL JSONB", () => {
    expect(postgresSql("SELECT value FROM json_each(?)").sql).toBe(
      "SELECT value FROM jeevika_json_values(($1)::text::jsonb)",
    );
  });

  it("rejects multiple statements and unsupported SQLite date modifiers", () => {
    expect(() => postgresSql("SELECT ?; SELECT ?")).toThrow(
      "Expected one PostgreSQL statement",
    );
    expect(() => postgresSql("SELECT date('now','start of month')")).toThrow(
      "Unsupported PostgreSQL date modifier",
    );
  });
});

describe("PostgreSQL tenant batches", () => {
  it("combines independently created repositories for the same tenant", async () => {
    const database = new PostgresDatabase(async () => {
      throw new Error("Transaction reached");
    }, "jeevika_staging_preview");
    const reports = tenantDb({ db: database, orgId: "demo" });
    const audit = tenantDb({ db: database, orgId: "demo" });
    await expect(
      reports.batch([
        audit.statement("SELECT id FROM activity WHERE org_id=:org"),
      ]),
    ).rejects.toThrow("Transaction reached");
  });

  it("rejects statements with a different tenant, schema, or connection", async () => {
    const connect = async () => {
      throw new Error("A rejected batch must never connect");
    };
    const database = new PostgresDatabase(connect, "jeevika_staging_preview");
    const scope = database.forOrganization("demo");
    const invalidScopes = [
      database.forOrganization("other-org"),
      new PostgresDatabase(connect, "jeevika_d1_rehearsal").forOrganization(
        "demo",
      ),
      new PostgresDatabase(
        async () => connect(),
        "jeevika_staging_preview",
      ).forOrganization("demo"),
    ];
    for (const other of invalidScopes) {
      await expect(
        scope.batch([
          other.prepare("SELECT id FROM activity WHERE org_id=?").bind("demo"),
        ]),
      ).rejects.toThrow("PostgreSQL statement is outside this tenant scope");
    }
  });
});
