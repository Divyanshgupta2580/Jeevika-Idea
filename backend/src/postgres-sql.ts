// Translate the SQLite expressions shared by the staging rehearsal and D1.
// Values stay in the driver parameter list. SQL comes only from application repositories.
const sqlTokens = /--[^\n]*|\/\*[\s\S]*?\*\/|'(?:''|[^'])*'|"(?:""|[^"])*"|[A-Za-z_][\w]*|\s+|./gs;
const utc = `statement_timestamp() AT TIME ZONE 'UTC'`;
const ist = `statement_timestamp() AT TIME ZONE 'Asia/Kolkata'`;
const iso = `'YYYY-MM-DD"T"HH24:MI:SS.MS"Z"'`;
const booleanPaths = new Set(["care", "pharmacy", "remote", "research", "guardian", "distress"]);
const numberPaths = new Set(["spo2", "systolic", "strengthMg", "units"]);
const previousChangesMarker = "\u0001";

export function postgresSql(source: string) {
  const tokens = source.match(sqlTokens) ?? [];
  let offset = 0;
  let parameters = 0;
  let mutating = false;
  let previousChanges = false;

  function argumentsSql(): string[] {
    const arguments_ = [];
    do {
      arguments_.push(fragment(true).trim());
    } while (tokens[offset++] === ",");
    if (tokens[offset - 1] !== ")") throw new Error("Unclosed PostgreSQL expression");
    return arguments_;
  }

  function call(name: string, args: string[]): string {
    const [first = "", second = "", third = ""] = args;
    switch (name.toLowerCase()) {
      case "changes": {
        if (first) throw new Error("Unexpected changes() arguments");
        previousChanges = true;
        return previousChangesMarker;
      }
      case "instr": return `strpos(${args.join(", ")})`;
      case "printf": {
        if (first !== "'%03d'") throw new Error("Unsupported PostgreSQL numeric format");
        return `lpad((${second})::text, greatest(3, length((${second})::text)), '0')`;
      }
      case "json": return `(${first})::text::jsonb`;
      case "json_array": return `json_build_array(${args.join(", ")})`;
      case "json_object": return `json_build_object(${args.join(", ")})`;
      case "json_group_array": return `coalesce(json_agg(${first})::text, '[]')`;
      case "json_each": return `jeevika_json_values((${first})::text::jsonb)`;
      case "json_extract": {
        if (/^\$\d+$/.test(second)) {
          return `(((${first})::text::jsonb #>> string_to_array(substr(${second}::text, 3), '.'))::boolean)::integer`;
        }
        const path = /^'\$\.([\w.]+)'$/.exec(second)?.[1];
        if (!path) throw new Error("Unsupported PostgreSQL JSON path");
        const value = `((${first})::text::jsonb #>> '{${path.replaceAll(".", ",")}}')`;
        if (booleanPaths.has(path)) return `(${value}::boolean)::integer`;
        if (numberPaths.has(path)) return `${value}::numeric`;
        return value;
      }
      case "julianday": {
        const value = `(${first})::text`;
        return `(CASE WHEN pg_input_is_valid(${value}, 'timestamp with time zone') THEN EXTRACT(EPOCH FROM ${value}::timestamptz) / 86400 + 2440587.5 END)`;
      }
      case "strftime": {
        if (first !== "'%Y-%m-%dT%H:%M:%fZ'") throw new Error("Unsupported PostgreSQL time format");
        if (second === "'now'" && !third) return `to_char(${utc}, ${iso})`;
        if (third === "'+1 day'" && args[3] === "'-330 minutes'") {
          return `to_char((${second})::date + interval '1 day' - interval '330 minutes', ${iso})`;
        }
        throw new Error("Unsupported PostgreSQL time modifier");
      }
      case "date": {
        if (first === "'now'" && !second) return `((${utc})::date)::text`;
        if (first === "'now'" && second === "'+330 minutes'") return `((${ist})::date)::text`;
        if (second === "'+330 minutes'") return `(((${first})::timestamptz AT TIME ZONE 'Asia/Kolkata')::date)::text`;
        if (/^'\+[0-9]+ days?'$/.test(second)) return `(((${first})::date + interval ${second})::date)::text`;
        if (!second) return `((${first})::date)::text`;
        throw new Error("Unsupported PostgreSQL date modifier");
      }
      case "sum": {
        if (/^event\s+(?:=|!=|IN\b|LIKE\b|NOT\b)/i.test(first)) return `sum((${first})::integer)`;
        break;
      }
      case "min":
      case "max":
        if (args.length > 1) {
          const operation = name.toLowerCase() === "min" ? "least" : "greatest";
          return `(CASE WHEN ${args.map((arg) => `(${arg}) IS NULL`).join(" OR ")} THEN NULL ELSE ${operation}(${args.join(", ")}) END)`;
        }
        break;
      default: break;
    }
    return `${name}(${args.join(", ")})`;
  }

  const functions = /^(?:changes|instr|printf|json|json_array|json_object|json_group_array|json_each|json_extract|julianday|strftime|date|sum|min|max)$/i;
  function fragment(inside: boolean): string {
    let output = "";
    while (offset < tokens.length) {
      const token = tokens[offset] ?? "";
      if (inside && (token === "," || token === ")")) break;
      offset++;
      if (token === ";" || token === previousChangesMarker) throw new Error("Expected one PostgreSQL statement");
      if (token === "?") {
        const parameter = `$${++parameters}`;
        const upcoming = tokens.slice(offset, offset + 8).join("");
        const nullCheck = /^\s+IS\s+(?:NOT\s+)?NULL\b/i.test(upcoming);
        const numberScope = /^\s+AS\s+exp_only\b/i.test(upcoming);
        output += nullCheck ? `${parameter}::text` : numberScope ? `${parameter}::bigint` : parameter;
      } else if (token === "(") {
        output += `(${argumentsSql().join(", ")})`;
      } else if (/^[A-Za-z_][\w]*$/.test(token)) {
        if (/^(?:INSERT|UPDATE|DELETE)$/i.test(token)) mutating = true;
        const next = /^\s+$/.test(tokens[offset] ?? "") ? offset + 1 : offset;
        if (/^INDEXED$/i.test(token) && /^BY$/i.test(tokens[next] ?? "") && /^\w+$/.test(tokens[next + 2] ?? "")) {
          // The SQLite planner hint is unnecessary in PostgreSQL. The index is copied separately.
          offset = next + 3;
        } else if (/^IS$/i.test(token) && tokens[next] === "?") {
          output += "IS NOT DISTINCT FROM";
        } else if (functions.test(token) && tokens[next] === "(") {
          offset = next + 1;
          output += call(token, argumentsSql());
        } else if (/^CURRENT_TIMESTAMP$/i.test(token)) {
          output += `to_char(${utc}, 'YYYY-MM-DD HH24:MI:SS')`;
        } else if (/^[a-z]\w*[A-Z]/.test(token)) {
          output += `"${token}"`;
        } else {
          output += token;
        }
      } else {
        output += token;
      }
    }
    return output;
  }

  let sql = fragment(false);
  if (/^\s*INSERT OR IGNORE INTO\b/i.test(sql)) {
    sql = sql.replace(/^(\s*)INSERT OR IGNORE INTO\b/i, "$1INSERT INTO") + " ON CONFLICT DO NOTHING";
  }
  if (previousChanges) sql = sql.replaceAll(previousChangesMarker, `$${parameters + 1}::bigint`);
  return { sql, parameters, mutating, previousChanges };
}
