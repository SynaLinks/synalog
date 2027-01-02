"""The database tables a program or a fixture reads, made for its test:

    # Table: orders(id: Int, price: Decimal(12, 2), tags: [Str]) = [(1, "2.50", ["a"])]

The types are Synalog's (docs/language/index.md), a record's value is a Python
dict, a decimal's a text, a time's 'YYYY-MM-DD HH:MM:SS'. One table a line.
"""

from __future__ import annotations

import ast
import json
import re

TABLE = re.compile(r"^#\s*Table:\s*(\w+)\((.*)\)\s*=\s*(\[.*\])\s*$", re.MULTILINE)

COLUMNS = {
    "sqlite": {"Int": "INTEGER", "Float": "REAL", "Str": "TEXT", "Bool": "BOOLEAN", "Time": "TIMESTAMP"},
    "duckdb": {"Int": "BIGINT", "Float": "DOUBLE", "Str": "VARCHAR", "Bool": "BOOLEAN", "Time": "TIMESTAMP"},
    "psql": {"Int": "bigint", "Float": "double precision", "Str": "text", "Bool": "boolean", "Time": "timestamp"},
    "trino": {"Int": "bigint", "Float": "double", "Str": "varchar", "Bool": "boolean", "Time": "timestamp(3)"},
    "presto": {"Int": "bigint", "Float": "double", "Str": "varchar", "Bool": "boolean", "Time": "timestamp"},
    "databricks": {"Int": "BIGINT", "Float": "DOUBLE", "Str": "STRING", "Bool": "BOOLEAN", "Time": "TIMESTAMP"},
    "clickhouse": {"Int": "Int64", "Float": "Float64", "Str": "String", "Bool": "Bool", "Time": "DateTime"},
    "bigquery": {"Int": "INT64", "Float": "FLOAT64", "Str": "STRING", "Bool": "BOOL", "Time": "DATETIME"},
    "mysql": {"Int": "BIGINT", "Float": "DOUBLE", "Str": "VARCHAR(100)", "Bool": "BOOLEAN", "Time": "DATETIME"},
}  # fmt: skip


def _split(text: str) -> list[str]:
    """`text` split at the commas outside brackets."""
    parts, depth = [""], 0
    for c in text:
        depth += (c in "([{") - (c in ")]}")
        if c == "," and not depth:
            parts.append("")
        else:
            parts[-1] += c
    return [p.strip() for p in parts]


def _fields(of: str) -> list[tuple[str, str]]:
    return [tuple(map(str.strip, field.split(":", 1))) for field in _split(of)]


class _Engine:
    """Writes the types and the values of one engine. `named` holds the
    record types PostgreSQL needs a name for."""

    def __init__(self, engine: str, table: str):
        self.engine, self.table, self.named = engine, table, {}

    def type(self, of: str) -> str:
        nullable = "Nullable({})" if self.engine == "clickhouse" else "{}"
        if of.startswith("["):
            item = self.type(of[1:-1])
            return {
                "sqlite": "TEXT", "mysql": "JSON", "duckdb": f"{item}[]", "psql": f"{item}[]", "databricks": f"ARRAY<{item}>", "bigquery": f"ARRAY<{item}>",
                "clickhouse": f"Array({item})", "trino": f"array({item})", "presto": f"array({item})",
            }[self.engine]  # fmt: skip
        if of.startswith("{"):
            fields = [(name, self.type(t)) for name, t in _fields(of[1:-1])]
            spaced = ", ".join(f"{name} {t}" for name, t in fields)
            if self.engine == "psql":
                name = f"{self.table}_record_{len(self.named)}"
                return self.named.setdefault(spaced, name)
            return {
                "sqlite": "TEXT", "mysql": "JSON", "duckdb": f"STRUCT({spaced})", "trino": f"row({spaced})",
                "presto": f"row({spaced})", "clickhouse": f"Tuple({spaced})",
                "bigquery": f"STRUCT<{spaced}>", "databricks": "STRUCT<" + ", ".join(f"{name}: {t}" for name, t in fields) + ">",
            }[self.engine]  # fmt: skip
        return nullable.format(of.upper() if of.startswith("Decimal") else COLUMNS[self.engine][of])

    def json(self, value, of: str) -> str:
        """A value inside a list or a record of SQLite or MySQL."""
        if of.startswith("[") and value is not None:
            return "JSON_ARRAY(" + ", ".join(self.json(x, of[1:-1]) for x in value) + ")"
        if of.startswith("{") and value is not None:
            return "JSON_OBJECT(" + ", ".join(f"'{name}', {self.json(value[name], t)}" for name, t in _fields(of[1:-1])) + ")"
        if of == "Bool" and value is not None:
            return f"json('{json.dumps(value)}')" if self.engine == "sqlite" else str(value).upper()
        return self.plain(value)

    @staticmethod
    def plain(value) -> str:
        if value is None:
            return "NULL"
        return "'" + value.replace("'", "''") + "'" if isinstance(value, str) else str(value).upper()

    def value(self, value, of: str) -> str:
        """`value` as an expression of the type `of`."""
        if self.engine in ("sqlite", "mysql") and of[0] in "[{":
            return self.json(value, of)
        if value is None or of[0] not in "[{":
            # A list or a record is never null on ClickHouse.
            return f"CAST({self.plain(value)} AS {self.type(of)})" if self.engine not in ("sqlite", "mysql") else self.plain(value)
        if of.startswith("["):
            items = ", ".join(self.value(x, of[1:-1]) for x in value)
            written = f"array({items})" if self.engine == "databricks" else f"ARRAY[{items}]"
            written = f"[{items}]" if self.engine == "clickhouse" else written
        else:
            items = [(name, self.value(value[name], t)) for name, t in _fields(of[1:-1])]
            values = ", ".join(v for _, v in items)
            written = {
                "duckdb": "{" + ", ".join(f"'{name}': {v}" for name, v in items) + "}", "clickhouse": f"tuple({values})", "bigquery": f"STRUCT({values})",
                "databricks": "named_struct(" + ", ".join(f"'{name}', {v}" for name, v in items) + ")",
            }.get(self.engine, f"ROW({values})")  # fmt: skip
        return f"CAST({written} AS {self.type(of)})"


def statements(engine: str, source: str) -> list[str]:
    """The SQL that makes the tables `source` names in its `# Table:` lines."""
    made = []
    for table, columns, rows in TABLE.findall(source):
        write = _Engine(engine, table)
        columns = _fields(columns)
        types = [(name, write.type(of)) for name, of in columns]
        made.append(f"DROP TABLE IF EXISTS {table}")
        for spaced, name in write.named.items():
            made += [f"DROP TYPE IF EXISTS {name} CASCADE", f"CREATE TYPE {name} AS ({spaced})"]
        options = " ENGINE = MergeTree ORDER BY tuple()" if engine == "clickhouse" else ""
        made.append(f"CREATE TABLE {table} ({', '.join(f'{name} {of}' for name, of in types)}){options}")
        values = [", ".join(write.value(v, of) for v, (_, of) in zip(row, columns)) for row in ast.literal_eval(rows)]
        made.append(f"INSERT INTO {table} " + " UNION ALL ".join(f"SELECT {row}" for row in values))
    return made
