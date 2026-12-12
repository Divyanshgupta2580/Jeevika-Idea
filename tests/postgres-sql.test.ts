import { describe, expect, it } from "vitest";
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
