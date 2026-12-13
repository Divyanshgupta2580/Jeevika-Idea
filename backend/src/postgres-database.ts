import type postgres from "postgres";
import type { Database, DbValue, Statement, WriteResult } from "./database";
import { postgresSql } from "./postgres-sql";

type UsePostgresClient = <T>(run: (client: postgres.Sql) => Promise<T>) => Promise<T>;

function safeNumber(text: string): number {
  const value = Number(text);
  if (!Number.isFinite(value) || (Number.isInteger(value) && !Number.isSafeInteger(value))) {
    throw new Error("PostgreSQL number exceeds the application range");
  }
  return value;
}

class PostgresStatement implements Statement {
  constructor(
    readonly owner: PostgresDatabase,
    readonly query: ReturnType<typeof postgresSql>,
    readonly values: DbValue[] = [],
  ) {}

  bind(...values: DbValue[]) {
    if (values.length !== this.query.parameters) throw new Error("Unexpected PostgreSQL parameter count");
    if (values.some(value => typeof value === "number" && (!Number.isFinite(value) ||
      (Number.isInteger(value) && !Number.isSafeInteger(value))))) {
      throw new Error("Invalid PostgreSQL number");
    }
    return new PostgresStatement(this.owner, this.query, values);
  }

  async first<T>(): Promise<T | null> {
    const [rows] = await this.owner.execute<T>([this]);
    return rows?.[0] ?? null;
  }

  async all<T>(): Promise<{ results: T[] }> {
    const [rows] = await this.owner.execute<T>([this]);
    return { results: Array.from(rows ?? []) };
  }

  async run(): Promise<WriteResult> {
    const [result] = await this.owner.execute([this]);
    return { meta: { changes: result?.count ?? 0 } };
  }
}

export class PostgresDatabase implements Database {
  readonly #useClient: UsePostgresClient;
  readonly #schema: string;
  readonly #orgId?: string;

  constructor(useClient: UsePostgresClient, schema: string, orgId?: string) {
    if (!/^jeevika_[a-z0-9_]{1,50}$/.test(schema)) throw new Error("Expected a dedicated PostgreSQL schema");
    this.#useClient = useClient;
    this.#schema = schema;
    this.#orgId = orgId;
  }

  forOrganization(orgId: string): Database {
    if (!orgId.trim() || (this.#orgId !== undefined && this.#orgId !== orgId)) {
      throw new Error("A consistent PostgreSQL organization is required");
    }
    return new PostgresDatabase(this.#useClient, this.#schema, orgId);
  }

  prepare(sql: string): Statement {
    if (this.#orgId === undefined) throw new Error("A PostgreSQL tenant scope is required");
    return new PostgresStatement(this, postgresSql(sql));
  }

  async batch(statements: Statement[]) {
    return (await this.execute(statements)).map(result => ({ meta: { changes: result.count } }));
  }

  async execute<T = unknown>(statements: Statement[]): Promise<(T[] & { count: number })[]> {
    const orgId = this.#orgId;
    if (orgId === undefined) throw new Error("A PostgreSQL tenant scope is required");
    const prepared = statements.map(statement => {
      // Repositories can construct statements independently through tenantDb.
      // Their batches must still use the same database connection, schema and tenant.
      if (!(statement instanceof PostgresStatement) || statement.owner.#useClient !== this.#useClient ||
          statement.owner.#schema !== this.#schema || statement.owner.#orgId !== orgId ||
          statement.values.length !== statement.query.parameters) {
        throw new Error("PostgreSQL statement is outside this tenant scope");
      }
      return statement;
    });
    const writes = prepared.some(statement => statement.query.mutating);
    try {
      return await this.#useClient(client => client.begin(writes ? "read write" : "read only", async transaction => {
        const [role] = await transaction<{ restricted: boolean }[]>`
          SELECT NOT r.rolsuper AND NOT r.rolbypassrls
            AND NOT pg_has_role(current_user, n.nspowner, 'MEMBER')
            AND NOT has_schema_privilege(current_user, n.oid, 'CREATE')
            AND EXISTS (SELECT 1 FROM pg_class c WHERE c.relnamespace=n.oid AND c.relname='clinics' AND c.relforcerowsecurity)
            AND NOT EXISTS (
              SELECT 1 FROM pg_class c JOIN pg_attribute a ON a.attrelid=c.oid
              WHERE c.relnamespace=n.oid AND c.relkind IN ('r','p') AND a.attname='org_id' AND NOT a.attisdropped
                AND (NOT c.relrowsecurity OR NOT c.relforcerowsecurity)
            ) AS restricted
          FROM pg_roles r CROSS JOIN pg_namespace n WHERE r.rolname=current_user AND n.nspname=${this.#schema}`;
        if (!role?.restricted) throw new Error("A non-owner PostgreSQL runtime role is required");
        await transaction`SELECT set_config('search_path', ${`pg_catalog, ${this.#schema}, pg_temp`}, true),
          set_config('jeevika.org_id', ${orgId}, true), set_config('TimeZone', 'UTC', true)`;
        // SQLite serializes writes. In PostgreSQL, serialize this organization's writes
        // so trigger checks across multiple rows see committed prior changes.
        if (writes) await transaction`SELECT pg_advisory_xact_lock(hashtextextended(${orgId}, 6148119))`;
        const results = [];
        let previousChanges: number | undefined;
        for (const { query, values } of prepared) {
          let parameters = values;
          if (query.previousChanges) {
            if (previousChanges === undefined) {
              throw new Error("changes() requires a previous write in the same PostgreSQL batch");
            }
            parameters = [...values, previousChanges];
          }
          const result = await transaction.unsafe(query.sql, parameters).parsers({
            16: raw => raw === "t" ? 1 : 0,
            20: safeNumber,
            1700: safeNumber,
          });
          results.push(result as unknown as T[] & { count: number });
          if (query.mutating) previousChanges = result.count;
        }
        return results;
      }));
    } catch (error) {
      if (error instanceof Error && "code" in error) {
        if (error.code === "23505") throw new Error("UNIQUE constraint failed");
        if (error.code === "23503") throw new Error("FOREIGN KEY constraint failed");
        if (error.code === "23514" && /^[A-Z_]+$/.test(error.message)) throw new Error(error.message);
        throw new Error(`PostgreSQL operation failed (${String(error.code)})`);
      }
      throw error;
    }
  }
}
