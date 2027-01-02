# License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

"""SQL runners for the synalog CLI: execute compiled SQL against real engines.

Each runner takes a SQL script (possibly multi-statement, as produced by
``synalog.compile``) and returns ``(columns, rows)`` for the last statement
that produced a result set.

Local engines (``sqlite``, ``duckdb``) read the project's database, a file
(``synalog load`` makes one), and never write to it; without one they run in
memory, on the files of ``loads``, a list of ``(table, path)`` pairs for csv/
tsv/json/jsonl/parquet files, loaded on every connection. Remote engines (``psql``, ``trino``, ``presto``, ``databricks``,
``bigquery``, ``clickhouse``, ``mysql``) connect over the network with the fields of the project's
``[connection]`` (``synalog.project.resolve``: ``synalog.toml``, its secrets
from the environment). Remote engines cannot ingest local ``loads`` files —
load those with your own tools. ``probe`` opens such a connection only to run
SELECT 1 and close — no session setup — testing it before or after it is
written (``synalog connect``).

Runners reproduce the runtime environment upstream Python Logica provides on
its own connections:
  - sqlite: Logica's UDFs (ArgMin/ArgMax, ARRAY_CONCAT, IN_LIST, Split, ...)
    registered via ``logica.common.sqlite3_logica`` when the ``logica``
    package is installed; plain sqlite3 otherwise.
  - duckdb: an ``ARRAY_CONCAT_AGG`` macro (flatten + list).
  - psql:   an ``ARRAY_CONCAT_AGG`` aggregate (array_cat).

The ``Today``/``Now`` built-in concepts need no runtime setup — the compiler
inlines them per dialect, so they work on every engine (including BigQuery and
read-only remote catalogs).

Each remote driver is an optional dependency, imported lazily so the package
installs without it; a missing driver raises ``RunnerUnavailable`` with the
``pip install`` hint.
"""

from __future__ import annotations

import codecs
import contextlib
import datetime
import decimal
import json
import math
import os
import re
import sqlite3
import time
from collections.abc import Mapping
from pathlib import Path

from . import _synalog

Result = tuple[list[str], list[tuple]]

# File formats accepted by the `loads` argument of run_sql.
LOAD_EXTENSIONS = {".csv", ".tsv", ".json", ".jsonl", ".ndjson", ".parquet"}

#: How DuckDB reads a csv: every line of it is data, but for the names of the
#: columns, and a column's type is that of all its values, not of the first ones.
_CSV = "read_csv(?, skip = 0, comment = '', sample_size = -1{})"

#: Where a project's database says which file each table was loaded from.
LOADS_TABLE = "_synalog_loads"

#: The name a project's DuckDB file is attached under.
DUCKDB_PROJECT = "synalog_project"


class RunnerUnavailable(Exception):
    """The engine has no local runner or its driver is not installed."""


def _quote(identifier: str) -> str:
    return '"' + identifier.replace('"', '""') + '"'


def _extension(path: str) -> str:
    ext = os.path.splitext(path)[1].lower()
    if ext not in LOAD_EXTENSIONS:
        raise ValueError(
            f"cannot load '{path}': supported formats are "
            + ", ".join(sorted(LOAD_EXTENSIONS))
            + "; convert it to one of them"
        )
    return ext


def _scalar(value):
    """A value as SQLite holds it: a decimal in a float, a time in a text."""
    if isinstance(value, (dict, list)):
        return json.dumps(value, default=_scalar)
    if isinstance(value, decimal.Decimal):
        return float(value)
    return value if value is None or isinstance(value, (bool, int, float, str, bytes)) else str(value)


def _refuse_json_mark(path: str) -> None:
    """DuckDB reads a JSON that starts with a byte order mark as one text."""
    with open(path, "rb") as f:
        if f.read(len(codecs.BOM_UTF8)) == codecs.BOM_UTF8:
            raise ValueError(f"cannot load '{path}': it starts with a byte order mark, which JSON does not have: save it as UTF-8 without one")


def _duckdb_reader(conn, path: str) -> str:
    """The table function that reads a data file at ``?`` on DuckDB. Raises
    ValueError for a csv whose lines have more cells than others: DuckDB makes
    one column of them, or leaves lines out."""
    ext = _extension(path)
    if ext == ".parquet":
        return "read_parquet(?)"
    if ext not in (".csv", ".tsv"):
        _refuse_json_mark(path)
        return "read_json(?)"
    if not os.path.getsize(path):
        raise ValueError(f"cannot load '{path}': no header row; name the columns on its first line")
    import duckdb

    reader = _CSV.format("")
    try:
        described = conn.execute(f"DESCRIBE SELECT * FROM {reader}", [path]).fetchall()
        names = [name for name, *_ in described]
        if len(names) == 1:  # is it a name that holds a separator, or lines that do not agree?
            for separator in (c for c in ",;|\t" if c in names[0]):
                conn.execute(f"DESCRIBE SELECT * FROM {_CSV.format(', delim = ?')}", [path, separator])
    except duckdb.InvalidInputException as e:
        raise ValueError(
            f"cannot load '{path}': its lines are not UTF-8 text with as many cells each as there are columns:"
            f" save it as UTF-8, complete the short lines, and quote a cell that holds a separator ({str(e).splitlines()[0]})"
        ) from e
    # DuckDB 1 reads a whole number past 64 bits as a float, and loses its digits.
    floats = [name for name, type_, *_ in described if type_ == "DOUBLE"]
    if floats:
        texts = _typed_csv(dict.fromkeys(floats, "VARCHAR"))
        columns = ['"' + name.replace('"', '""') + '"' for name in floats]
        whole = ", ".join(
            f"bool_and(regexp_full_match(trim({c}), '[+-]?[0-9]+') AND TRY_CAST({c} AS HUGEINT) IS NOT NULL)" for c in columns
        )
        (found,) = conn.execute(f"SELECT {whole} FROM {texts}", [path]).fetchall()
        reader = _typed_csv({name: "HUGEINT" for name, is_whole in zip(floats, found) if is_whole})
    return reader


def _typed_csv(types: Mapping[str, str]) -> str:
    """`_CSV` with the types of some of its columns."""
    listed = ", ".join("'" + name.replace("'", "''") + f"': '{type_}'" for name, type_ in types.items())
    return _CSV.format(f", types = {{{listed}}}" if types else "")


def _duckdb_records(path: str) -> Result:
    """The columns and rows of a csv or a parquet file, for SQLite. Its dates
    and times are texts: those of a csv stay as written."""
    import duckdb

    with duckdb.connect() as conn:
        reader = _duckdb_reader(conn, path)
        if reader.startswith("read_csv"):
            described = conn.execute(f"DESCRIBE SELECT * FROM {reader}", [path]).fetchall()
            reader = _typed_csv({
                name: "HUGEINT" if type_ == "HUGEINT" else "VARCHAR"
                for name, type_, *_ in described
                if type_.startswith(("DATE", "TIME", "HUGEINT"))
            })
        cur = conn.execute(f"SELECT * FROM {reader}", [path])
        return [col[0] for col in cur.description], [tuple(map(_scalar, row)) for row in cur.fetchall()]


def _json_records(path: str) -> Result:
    """The columns and rows of a JSON file: an array of objects, or one a line."""
    _refuse_json_mark(path)
    with open(path, encoding="utf-8") as f:
        records = json.load(f) if _extension(path) == ".json" else [json.loads(line) for line in f if line.strip()]
    if not isinstance(records, list) or not all(
        isinstance(r, dict) for r in records
    ):
        raise ValueError(f"cannot load '{path}': expected an array of JSON objects: write [{{\"column\": value}}, ...]")
    columns: dict[str, None] = {}
    for record in records:
        for key in record:
            columns.setdefault(key, None)
    if not columns:
        raise ValueError(f"cannot load '{path}': no records; it needs at least one, whose keys are the columns")
    names = list(columns)
    return names, [tuple(_scalar(r.get(c)) for c in names) for r in records]


def _load_sqlite(conn: sqlite3.Connection, table: str, path: str) -> None:
    columns, rows = _duckdb_records(path) if _extension(path) in (".csv", ".tsv", ".parquet") else _json_records(path)
    for row in rows:
        for column, value in zip(columns, row):
            if isinstance(value, float) and math.isnan(value):
                raise ValueError(
                    f"cannot load '{path}': its column '{column}' holds a NaN, which SQLite does not have:"
                    " leave the cell empty for a null, or use the engine duckdb"
                )
            if isinstance(value, int) and not -(2**63) <= value < 2**63:
                raise ValueError(
                    f"cannot load '{path}': {value} in its column '{column}' is past the 64 bits of SQLite's integers:"
                    " put a letter before it for a text, or use the engine duckdb"
                )
    column_list = ", ".join(_quote(c) for c in columns)
    placeholders = ", ".join("?" * len(columns))
    conn.execute(f"DROP TABLE IF EXISTS {_quote(table)}")
    conn.execute(f"CREATE TABLE {_quote(table)} ({column_list})")
    conn.executemany(f"INSERT INTO {_quote(table)} VALUES ({placeholders})", rows)


def _split_sqlite_statements(sql: str) -> list[str]:
    """Split a script into statements using sqlite's own tokenizer."""
    statements, current = [], ""
    for line in sql.splitlines(keepends=True):
        current += line
        if sqlite3.complete_statement(current):
            if current.strip():
                statements.append(current)
            current = ""
    if current.strip():
        statements.append(current)
    return statements


def split_statements(sql: str) -> list[str]:
    """The statements of a script: split on semicolons outside quotes
    ('...', "...", `...`), dollar-quoted blocks ($$...$$) and comments."""
    statements, current, i, n = [], [], 0, len(sql)
    while i < n:
        ch = sql[i]
        if ch in "'\"`":
            j = i + 1
            while j < n:
                if sql[j] == ch:
                    if j + 1 < n and sql[j + 1] == ch:  # an escaped quote
                        j += 2
                        continue
                    break
                j += 1
            current.append(sql[i : j + 1])
            i = j + 1
        elif sql.startswith("$$", i):
            j = sql.find("$$", i + 2)
            j = n if j < 0 else j + 2
            current.append(sql[i:j])
            i = j
        elif sql.startswith("--", i):
            j = sql.find("\n", i)
            j = n if j < 0 else j + 1
            current.append(sql[i:j])
            i = j
        elif ch == ";":
            statement = "".join(current).strip()
            if _has_code(statement):
                statements.append(statement)
            current = []
            i += 1
        else:
            current.append(ch)
            i += 1
    tail = "".join(current).strip()
    if _has_code(tail):
        statements.append(tail)
    return statements


def _has_code(statement: str) -> bool:
    """True if a statement holds more than comments."""
    return any(line.strip() and not line.strip().startswith("--") for line in statement.splitlines())


class Session:
    """A connection to an engine, kept open across the statements of a plan.

    ``run(script)`` runs every statement of a script and returns the
    ``(columns, rows)`` of the last one that produced rows.
    """

    engine = ""

    def run(self, script: str) -> Result:
        columns: list[str] = []
        rows: list[tuple] = []
        for statement in split_statements(script):
            result = self.execute(statement)
            if result is not None:
                columns, rows = result
        return columns, rows

    def execute(self, statement: str) -> Result | None:
        """Run one statement; its ``(columns, rows)`` if it returns rows."""
        raise NotImplementedError

    def add_clingo(self, source: str, import_root: list[str] | None) -> None:
        """Give the connection the function `Clingo`: asked of DuckDB's alone."""
        raise RunnerUnavailable(
            "Clingo(...) on duckdb is a function of the connection, which this session does not add:"
            " make it a synalog.runners.DuckDbSession whose `conn` is your connection"
        )

    def close(self) -> None:
        pass

    def snapshot(self):
        """A context in which the statements of a plan read one state of the
        database (a transaction, on an engine that has them)."""
        return contextlib.nullcontext()

    def set_up(self, steps: list[dict]) -> None:
        """Before the snapshot: what a plan creates and leaves for the others."""

    def take_turns(self, steps: list[dict]) -> None:
        """Wait for the runs that write the lasting tables of this plan."""

    def savepoint(self):
        """A context whose failure leaves the snapshot usable."""
        return contextlib.nullcontext()

    def __enter__(self):
        return self

    def __exit__(self, *exc):
        self.close()


def _refused(name: str):
    def refuse(*_args):
        raise sqlite3.ProgrammingError(f"{name} is not available: a program reads tables only, load the file as a table")
    return refuse


def number_text(value):
    """The text of a number, the same on every engine (`ToString`): a whole
    number below 10^18 with all its digits; any other below 10^38 as its
    shortest text (the one that reads back as the same double) shows it,
    rounded half away from zero to 15 significant digits but at most 15
    decimals, in plain decimal, without trailing zeros; from 10^38 as SQLite
    writes it. The compiled SQL of the other engines follows the same rule."""
    if value is None:
        return None
    if isinstance(value, int):
        return str(value)
    if math.isinf(value):
        return "Infinity" if value > 0 else "-Infinity"
    a = abs(value)
    if math.isnan(value) or a >= 1e38:
        text = "%.15g" % value
        mantissa, _, exponent = text.partition("e")
        if exponent and "." not in mantissa:
            text = mantissa + ".0e" + exponent
        return text
    if a < 5e-16:
        return "0"
    if value == int(value) and a < 1e18:
        return str(int(value))
    exact = decimal.Decimal(repr(value))
    places = 15 if a < 1 else 15 - len(str(int(abs(exact))))
    rounded = exact.quantize(decimal.Decimal(1).scaleb(-places), rounding=decimal.ROUND_HALF_UP)
    text = format(rounded, "f")
    return text.rstrip("0").rstrip(".") if "." in text else text


def _in_order(value):
    """A key that orders values as the other engines do: a list or a record by
    what it holds, a null after any value."""
    if isinstance(value, dict):
        value = list(value.values())
    if isinstance(value, list):
        return (0, 2, [_in_order(x) for x in value])
    return (value is None, int(isinstance(value, str)), "" if value is None else value)


def _json(value) -> str:
    """JSON as SQLite writes it: lists are equal when their text is."""
    return json.dumps(value, separators=(",", ":"), ensure_ascii=False)


class _ArgMin:
    """Logica's `ArgMin(item, score, limit)` and `ArgMax`, ordered by the
    score, then by the item, nulls last: of tied scores, ArgMin keeps the
    least item and ArgMax the greatest, as on the other engines (Logica's
    keep the first one they see). A null limit keeps every item (`Array=`).
    A list or a record comes as a blob of its JSON."""

    descending = False

    def __init__(self):
        self.pairs = []
        self.limit = None

    def step(self, item, score, limit):
        if limit is not None and limit <= 0:
            raise ValueError(f"{type(self).__name__[1:]}'s limit must be positive: keep 1 value or more")
        self.limit = limit
        self.pairs.append([json.loads(x) if isinstance(x, bytes) else x for x in (score, item)])

    def finalize(self):
        # A null sorts after every value, in both directions.
        def key(pair):
            missing = [(x is None) != self.descending for x in pair]
            return (missing[0], _in_order(pair[0]), missing[1], _in_order(pair[1]))

        ordered = sorted(self.pairs, key=key, reverse=self.descending)
        return _json([item for _, item in ordered[: self.limit]])


class _ArgMax(_ArgMin):
    descending = True


class _Set:
    """Logica's `DistinctListAgg` (`Set=`), in order as on the other engines:
    numbers, then text, a null last; null over no rows."""

    def __init__(self):
        self.items = set()

    def step(self, item):
        self.items.add(item)

    def finalize(self):
        ordered = sorted(self.items, key=lambda x: (x is None, isinstance(x, str), x))
        return _json(ordered) if ordered else None


def _compare_json(a: str, b: str) -> int:
    """The collation of lists and records."""
    a, b = _in_order(json.loads(a)), _in_order(json.loads(b))
    return (a > b) - (a < b)


class _ConcatAgg:
    """`Agg++`, the lists of the rows one after the other."""

    def __init__(self):
        self.items = []

    def step(self, items):
        self.items += json.loads(items or "[]")

    def finalize(self):
        return _json(self.items)


def _sorted_json(text, once):
    """A list of lists or records (JSON), in order; each value once if asked."""
    if text is None:
        return None
    items = sorted(json.loads(text), key=_in_order)
    return _json([x for i, x in enumerate(items) if not (once and i and items[i - 1] == x)])


_NUMBER = re.compile(r"\s*[+-]?(\d+(\.\d*)?|\.\d+)(e[+-]?\d+)?\s*", re.I | re.A)


def _to_int64(value):
    """`ToInt64`: SQLite's CAST makes 0 of a text that is no number."""
    if value is None or isinstance(value, int):
        return value
    if isinstance(value, str) and not _NUMBER.fullmatch(value):
        raise ValueError(f"ToInt64: {value!r} is not a number")
    whole = int(decimal.Decimal(value.strip() if isinstance(value, str) else value).to_integral_value(decimal.ROUND_HALF_UP))
    if not -(2**63) <= whole < 2**63:
        raise ValueError(f"ToInt64: {value!r} is not a 64-bit integer")
    return whole


def _to_float64(value):
    """`ToFloat64`: as `_to_int64`."""
    if isinstance(value, str) and not _NUMBER.fullmatch(value) and value.strip().lower() not in ("nan", "infinity", "-infinity"):
        raise ValueError(f"ToFloat64: {value!r} is not a number")
    return None if value is None else float(value)


def _try_cast(value, sql_type: str):
    """`TryCast`: null where the value is none of the type. SQLite has no such
    cast, nor dates: theirs are their texts."""
    name, _, size = sql_type.strip().upper().partition("(")
    name = name.strip()
    bits = {"TINYINT": 8, "SMALLINT": 16, "INT2": 16, "INT16": 16, "INT": 32, "INTEGER": 32, "INT4": 32, "INT32": 32}.get(name, 64)
    if value is None:
        return None
    try:
        if name in ("BIGINT", "INT64", "INT8", "LONG", "SIGNED") or bits < 64:
            whole = _to_int64(value)
            return whole if -(2 ** (bits - 1)) <= whole < 2 ** (bits - 1) else None
        if name in ("DOUBLE", "DOUBLE PRECISION", "FLOAT", "REAL", "FLOAT64", "FLOAT32", "FLOAT8", "FLOAT4"):
            return _to_float64(value)
        if name in ("DECIMAL", "NUMERIC") and size:
            digits, scale, *_ = [int(n) for n in size.rstrip(")").split(",")] + [0]
            _to_float64(value)
            exact = decimal.Decimal(str(value).strip()).quantize(decimal.Decimal(1).scaleb(-scale), rounding=decimal.ROUND_HALF_UP)
            return float(exact) if abs(exact) < 10 ** (digits - scale) else None
        if name in ("TEXT", "VARCHAR", "CHAR", "STRING"):
            return number_text(value) if isinstance(value, float) else str(value)
        if name == "DATE":
            return datetime.date.fromisoformat(str(value).strip()).isoformat()
        if name in ("TIMESTAMP", "DATETIME"):
            return datetime.datetime.fromisoformat(str(value).strip()).isoformat(" ")
        if name in ("BOOL", "BOOLEAN"):
            return {"true": 1, "false": 0, "1": 1, "0": 0}.get(str(value).strip().lower())
    except (ValueError, OverflowError, decimal.InvalidOperation):
        return None
    raise ValueError(f"TryCast to {sql_type!r} is not available on SQLite: it has no such type, cast to TEXT and compare texts")


def _saying(why: list, function):
    """The function, which leaves why it fails in ``why``: SQLite says only
    that a function raised an exception."""

    def call(*values):
        try:
            return function(*values)
        except ValueError as e:
            why[:] = [str(e)]
            raise

    return call


def _power(x: float, by: float) -> float:
    """As DuckDB has it, where Python raises: past the largest float an
    infinity, as SQLite's own `*`, and a NaN, a null here, of no real number."""
    try:
        return math.pow(x, by)
    except OverflowError:
        return -math.inf if x < 0 and by % 2 == 1 else math.inf
    except ValueError:
        return math.inf if x == 0 else math.nan


def sqlite_semantics(conn: sqlite3.Connection) -> list:
    """Give a connection the functions synalog's SQL calls, Logica's among them,
    and make SQLite's string functions behave as on the other engines: UPPER and
    LOWER convert every letter, not only ASCII ones (`Upper("café")`), LIKE
    tells upper from lower case, and Split of a null is null. Returns the list
    where a text that is no number leaves its error."""
    try:
        from logica.common import sqlite3_logica

        sqlite3_logica.ExtendConnectionWithLogicaFunctions(conn)
    except ImportError:
        pass  # best effort: most programs only need plain sqlite3
    why: list = []
    # `search` compiles to the REGEXP operator, which sqlite3 leaves undefined:
    # `X REGEXP Y` calls `regexp(Y, X)`.
    conn.create_function("REGEXP", 2, lambda pattern, value: value is not None and re.search(pattern, value) is not None)
    conn.create_function("UPPER", 1, lambda s: s.upper() if isinstance(s, str) else s, deterministic=True)
    conn.create_function("LOWER", 1, lambda s: s.lower() if isinstance(s, str) else s, deterministic=True)
    conn.execute("PRAGMA case_sensitive_like = ON")
    conn.create_aggregate("ArgMin", 3, _ArgMin)
    conn.create_aggregate("ArgMax", 3, _ArgMax)
    conn.create_aggregate("DistinctListAgg", 1, _Set)
    conn.create_aggregate("ARRAY_CONCAT_AGG", 1, _ConcatAgg)
    conn.create_function(
        "ARRAY_CONCAT",
        2,
        lambda a, b: None if a is None or b is None else _json(json.loads(a) + json.loads(b)),
        deterministic=True,
    )
    conn.create_function("SYNALOG_INT64", 1, _saying(why, _to_int64), deterministic=True)
    conn.create_function("SYNALOG_FLOAT64", 1, _saying(why, _to_float64), deterministic=True)
    conn.create_function("SYNALOG_TRY_CAST", 2, _saying(why, _try_cast), deterministic=True)
    conn.create_function("SYNALOG_SORTED", 2, _sorted_json, deterministic=True)
    conn.create_collation("SYNALOG_JSON", _compare_json)
    # The text of a number: SQLite has no exact decimals to round it with.
    conn.create_function("SYNALOG_NUMBER_TEXT", 1, number_text, deterministic=True)
    # Logica's Split fails on a null; a null splits to null.
    conn.create_function(
        "Split", 2,
        lambda text, sep: None if text is None or sep is None else _json(text.split(sep)),
        deterministic=True,
    )
    # SQLite has no regular expressions of its own: RegexpReplace replaces
    # every match and RegexpExtract gives the first, null without one, as
    # on the other engines.
    conn.create_function(
        "REGEXP_REPLACE", 3,
        lambda text, pattern, by: None if None in (text, pattern, by) else re.sub(pattern, by, text),
        deterministic=True,
    )
    conn.create_function(
        "REGEXP_EXTRACT", 2,
        lambda text, pattern: None if None in (text, pattern) else (lambda m: m.group(0) if m else None)(re.search(pattern, text)),
        deterministic=True,
    )
    # Of the decimals that floats stand for, as `repr` writes them.
    digits = decimal.Context(prec=700)
    conn.create_function(
        "SYNALOG_REMAINDER", 2,
        lambda a, b: None if a is None or not b else (int if isinstance(a, int) and isinstance(b, int) else float)(
            digits.remainder(decimal.Decimal(repr(a)), decimal.Decimal(repr(b)))
        ),
        deterministic=True,
    )
    # Logica's math functions fail on a null; the math of a null is null.
    for name, arity, function in [
        ("SQRT", 1, lambda x: float(x) ** 0.5), ("POW", 2, _power),
        ("Exp", 1, math.exp), ("Log", 1, math.log), ("Sin", 1, math.sin), ("Cos", 1, math.cos),
        ("Asin", 1, math.asin), ("Acos", 1, math.acos), ("Floor", 1, math.floor),
    ]:
        conn.create_function(
            name, arity,
            lambda *args, f=function: None if None in args else f(*args),
            deterministic=True,
        )
    # A program reaches no file, process or service: Logica's functions that
    # do are not on the connection.
    for name, arity in [("ReadFile", 1), ("WriteFile", 2), ("PrintToConsole", 1),
                        ("Intelligence", 1), ("RunClingo", 1), ("RunClingoFile", 1)]:
        conn.create_function(name, arity, _refused(name))
    return why


def _project_file(connection: Mapping, loads) -> str:
    """The database file of a project on a local engine."""
    path = connection["path"]
    if loads:
        raise ValueError(f"the project has its database, {path}: load the files into it, synalog load FILE ...")
    if not os.path.isfile(path):
        raise RunnerUnavailable(f"the project's database, {path}, does not exist: make it from its data files, synalog load FILE ...")
    return path


#: How a program that stores a predicate begins, comments apart.
_ATTACH_MEMORY = re.compile(r"(?:\s*--[^\n]*\n)*\s*ATTACH DATABASE ':memory:' AS (\w+)\s*;?\s*")


class SqliteSession(Session):
    engine = "sqlite"

    def __init__(self, loads=(), connection: Mapping | None = None):
        if connection is None:
            self.conn = sqlite3.connect(":memory:")
        else:
            uri = Path(_project_file(connection, loads)).absolute().as_uri()
            self.conn = sqlite3.connect(f"{uri}?mode=ro", uri=True)
        self.why = sqlite_semantics(self.conn)
        for table, path in loads:
            _load_sqlite(self.conn, table, path)

    def run(self, script: str) -> Result:
        # sqlite's own tokenizer knows its statements best.
        columns: list[str] = []
        rows: list[tuple] = []
        for statement in _split_sqlite_statements(script):
            result = self.execute(statement)
            if result is not None:
                columns, rows = result
        return columns, rows

    def execute(self, statement: str) -> Result | None:
        # The program run before has attached it: SQLite refuses a second time.
        attached = _ATTACH_MEMORY.fullmatch(statement)
        if attached and attached[1] in [name for _, name, _ in self.conn.execute("PRAGMA database_list")]:
            return None
        try:
            cur = self.conn.execute(statement)
            if cur.description is None:
                return None
            return [col[0] for col in cur.description], cur.fetchall()
        except sqlite3.OperationalError as e:
            if self.why:
                raise sqlite3.OperationalError(self.why.pop()) from e
            raise

    def close(self) -> None:
        self.conn.close()


#: `++=`. Temporary: the session's own, never stored in the database.
DUCKDB_ARRAY_CONCAT_AGG = "CREATE TEMP MACRO IF NOT EXISTS ARRAY_CONCAT_AGG(x) AS flatten(list(x))"


class DuckDbSession(Session):
    engine = "duckdb"

    def __init__(self, loads=(), connection: Mapping | None = None):
        try:
            import duckdb
        except ImportError:
            raise RunnerUnavailable(
                "The duckdb engine needs the 'duckdb' package: pip install duckdb"
            ) from None
        path = _project_file(connection, loads) if connection is not None else None
        # What a run computes is stored in memory, beside the project's file.
        self.conn = duckdb.connect(":memory:")
        if path is not None:
            self._attach(path)
        self.conn.execute(DUCKDB_ARRAY_CONCAT_AGG)
        for table, path in loads:
            self.conn.execute(f"CREATE OR REPLACE TABLE {_quote(table)} AS SELECT * FROM {_duckdb_reader(self.conn, path)}", [path])
        # The files to load are loaded: from here a program reads only tables.
        # DuckDB otherwise opens the file a table name designates (`secret.csv`,
        # `"secret"."parquet"`), installs the extension that reads it, or takes
        # the Python variable of that name.
        for setting in (
            "python_enable_replacements = false",
            "autoinstall_known_extensions = false",
            "autoload_known_extensions = false",
            "enable_external_access = false",
            "lock_configuration = true",
        ):
            self.conn.execute(f"SET {setting}")

    def _attach(self, path: str) -> None:
        """Read the tables of the file at `path` by the names they have there."""
        quoted = path.replace("'", "''")
        self.conn.execute(f"ATTACH '{quoted}' AS {DUCKDB_PROJECT} (READ_ONLY)")
        self.conn.execute(f"SET search_path = 'memory.main,{DUCKDB_PROJECT}.main'")
        # A schema is looked up in the first database alone.
        for schema, table in self.conn.execute(
            "SELECT table_schema, table_name FROM information_schema.tables"
            f" WHERE table_catalog = '{DUCKDB_PROJECT}' AND table_schema NOT IN ('main', 'synalog_home')"
        ).fetchall():
            self.conn.execute(f"CREATE SCHEMA IF NOT EXISTS {_quote(schema)}")
            name = f"{_quote(schema)}.{_quote(table)}"
            self.conn.execute(f"CREATE VIEW {name} AS SELECT * FROM {DUCKDB_PROJECT}.{name}")

    def run(self, script: str) -> Result:
        # duckdb executes multi-statement scripts and returns the last result
        # (no cursor at all for a script of comments).
        cur = self.conn.execute(script)
        if cur is None or cur.description is None:
            return [], []
        return [col[0] for col in cur.description], cur.fetchall()

    def execute(self, statement: str) -> Result | None:
        cur = self.conn.execute(statement)
        if cur is None or cur.description is None:
            return None
        return [col[0] for col in cur.description], cur.fetchall()

    def add_clingo(self, source: str, import_root: list[str] | None) -> None:
        """The function `Clingo` of the program `source` (`_synalog.clingo`)."""
        try:
            import numpy  # noqa: F401 - DuckDB calls a Python function through it
        except ImportError:
            raise RunnerUnavailable("Clingo(...) on duckdb needs the 'numpy' package: pip install numpy") from None

        failed: dict[str, str] = {}

        def models(by, predicates, facts):
            # DuckDB calls a function that fails again and again: a search out
            # of time would take its time each time.
            call = json.dumps([by, predicates, facts])
            if call in failed:
                raise ValueError(failed[call])
            try:
                # A `List=` of no rows is null.
                found = _synalog.clingo(source, by, predicates or [], facts or [], import_root=import_root)
            except ValueError as e:
                failed[call] = str(e)
                raise
            return [{"model_id": i, "model": model} for i, model in enumerate(found)]

        import duckdb

        with contextlib.suppress(duckdb.InvalidInputException):
            self.conn.remove_function("Clingo")  # of the program run before
        fact = "STRUCT(predicate VARCHAR, args VARCHAR[])"
        self.conn.create_function(
            "Clingo",
            models,
            ["VARCHAR", "VARCHAR[]", f"{fact}[]"],
            f"STRUCT(model_id BIGINT, model {fact}[])[]",
            null_handling="special",
        )

    def close(self) -> None:
        self.conn.close()



# `ARRAY_CONCAT_AGG` for `++=`, created once per database, in synalog's schema
# (`synalog_home`), as everything synalog creates. Two sessions replacing it at
# once collide ("tuple concurrently updated"), so it is created only when
# missing, and one created meanwhile by another session is as good. A session
# that may not create it (read-only) runs the queries without `++=`.
PSQL_ARRAY_CONCAT_AGG = """DO $$ BEGIN
  -- Created only where missing: `IF NOT EXISTS` needs the right to create one.
  IF NOT EXISTS (SELECT 1 FROM pg_namespace WHERE nspname = 'synalog_home') THEN
    CREATE SCHEMA synalog_home;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_proc WHERE proname = 'array_concat_agg'
                 AND pronamespace = 'synalog_home'::regnamespace) THEN
    CREATE AGGREGATE synalog_home.ARRAY_CONCAT_AGG(anycompatiblearray) (SFUNC = array_cat, STYPE = anycompatiblearray);
  END IF;
EXCEPTION WHEN duplicate_function OR unique_violation
  OR read_only_sql_transaction OR insufficient_privilege THEN NULL;
END $$"""

def _psql_connect(c: Mapping, **kwargs):
    """A psycopg connection from a ``psql`` connection's fields; ``kwargs``
    are extra arguments to ``psycopg.connect`` (a probe's connect timeout)."""
    try:
        import psycopg
    except ImportError as e:
        # psycopg[binary] is a dependency of synalog; plain psycopg without the
        # system's libpq fails here with "no pq wrapper available".
        raise RunnerUnavailable(
            f"The psql engine needs psycopg with its libpq ({e}): pip install 'psycopg[binary]'"
        ) from None
    return psycopg.connect(
        host=c["host"],
        port=c.get("port", 5432),
        dbname=c["database"],
        user=c["user"],
        password=c.get("password"),
        sslmode=c.get("sslmode", "prefer"),
        options=f"-csearch_path={c['schema']}" if c.get("schema") else None,
        autocommit=True,
        **kwargs,
    )


class PsqlSession(Session):
    engine = "psql"

    def __init__(self, connection: Mapping | None, loads=()):
        _reject_loads(loads, "psql")
        # The connection first: without one, the driver is beside the point.
        c = _require_connection("psql", connection)
        self.conn = _psql_connect(c)
        self.cur = self.conn.cursor()
        self.cur.execute(PSQL_ARRAY_CONCAT_AGG)
        # A plan's statements read one snapshot: a source changed between two
        # of them is not read in both of its versions.
        import psycopg  # already imported by _psql_connect

        self.conn.isolation_level = psycopg.IsolationLevel.REPEATABLE_READ

    def run(self, script: str) -> Result:
        # PostgreSQL runs a whole script in one call; keep the last result set.
        self.cur.execute(script)
        columns: list[str] = []
        rows: list[tuple] = []
        while True:
            if self.cur.description is not None:
                columns = [col[0] for col in self.cur.description]
                rows = self.cur.fetchall()
            if not self.cur.nextset():
                break
        return columns, rows

    def execute(self, statement: str) -> Result | None:
        columns, rows = self.run(statement)
        return (columns, rows) if columns else None

    def snapshot(self):
        return self.conn.transaction()

    # Two transactions that create one schema, type or table: the second waits
    # for the first, then fails, as `IF NOT EXISTS` was true when it looked.
    def set_up(self, steps: list[dict]) -> None:
        # Committed at once, or the others would wait for the whole plan.
        with self.conn.transaction():
            self._lock("synalog_home")
            for step in steps:
                if step["kind"] == "setup" and _has_code(step["sql"]):
                    self.run(step["sql"])

    def take_turns(self, steps: list[dict]) -> None:
        # In one order, so that no two runs wait for each other.
        for table in sorted({t for step in steps for text in _texts(step) for t in _PSQL_LASTING_TABLE.findall(text)}):
            self._lock(table)

    def _lock(self, name: str) -> None:
        """Hold a name until the transaction ends."""
        self.cur.execute("SELECT pg_advisory_xact_lock(hashtextextended(%s, 0))", (name,))

    def savepoint(self):
        # Within the snapshot's transaction, a nested one is a savepoint.
        return self.conn.transaction() if self.conn.info.transaction_status else contextlib.nullcontext()

    def close(self) -> None:
        self.conn.close()


# ---------------------------------------------------------------------------
# Remote engines (network drivers, lazily imported)
# ---------------------------------------------------------------------------


def _require_connection(engine: str, connection: Mapping | None) -> Mapping:
    """The project's connection to ``engine``, or what to do without one."""
    if not connection or connection.get("engine", engine) != engine:
        raise RunnerUnavailable(
            f"The {engine} engine needs the project's connection: run"
            f" 'synalog connect {engine} key=value ...' in the project's folder"
            " (it writes synalog.toml, the secrets in .env)"
        )
    return connection


def _reject_loads(loads, engine: str) -> None:
    if loads:
        raise RunnerUnavailable(
            f"The {engine} runner cannot load local files into the database;"
            " load them with your own tools, or use --engine duckdb/sqlite"
        )


class DbapiSession(Session):
    """A DB-API connection whose client takes one statement per call."""

    def __init__(self, engine: str, conn):
        self.engine = engine
        self.conn = conn
        self.cur = conn.cursor()

    def execute(self, statement: str) -> Result | None:
        self.cur.execute(statement)
        if self.cur.description is None:
            return None
        return [col[0] for col in self.cur.description], self.cur.fetchall()

    def close(self) -> None:
        self.conn.close()


def _trino_connect(c: Mapping):
    """A trino.dbapi connection from a ``trino`` connection's fields."""
    try:
        import trino
    except ImportError:
        raise RunnerUnavailable(
            "The trino engine needs the 'trino' package: pip install trino"
        ) from None

    auth = None
    if c.get("auth") == "password":
        auth = trino.auth.BasicAuthentication(c["user"], c.get("password", ""))
    elif c.get("auth") == "jwt":
        auth = trino.auth.JWTAuthentication(c.get("password", ""))
    return trino.dbapi.connect(
        host=c["host"],
        port=int(c.get("port", 8080)),
        user=c["user"],
        catalog=c.get("catalog"),
        schema=c.get("schema"),
        # Credentials only travel over https.
        http_scheme="https" if auth else c.get("scheme", "http"),
        auth=auth,
    )


def _trino_session(connection: Mapping | None, loads) -> Session:
    _reject_loads(loads, "trino")
    return DbapiSession("trino", _trino_connect(_require_connection("trino", connection)))


def decode_presto(description, rows) -> list[tuple]:
    """`rows` with their lists decoded: the client gives a list as JSON, and
    each list or record in it as JSON text again."""

    def decode(value, type_: str):
        if value is None or not type_.startswith(("array", "map")):
            return value
        value = json.loads(value) if isinstance(value, str) else value
        if not type_.startswith("array("):
            return value
        return [decode(x, type_[len("array(") : -1]) for x in value]

    types = [str(column[1] or "") for column in description]
    return [tuple(decode(value, type_) for value, type_ in zip(row, types, strict=True)) for row in rows]


class PrestoSession(DbapiSession):
    def execute(self, statement: str) -> Result | None:
        result = super().execute(statement)
        return result and (result[0], decode_presto(self.cur.description, result[1]))


def _presto_connect(c: Mapping):
    """A prestodb.dbapi connection from a ``presto`` connection's fields."""
    try:
        import prestodb
    except ImportError:
        raise RunnerUnavailable(
            "The presto engine needs the 'presto-python-client' package:"
            " pip install presto-python-client"
        ) from None

    auth = None
    if c.get("auth") == "password":
        auth = prestodb.auth.BasicAuthentication(c["user"], c.get("password", ""))
    return prestodb.dbapi.connect(
        host=c["host"],
        port=int(c.get("port", 8080)),
        user=c["user"],
        catalog=c.get("catalog"),
        schema=c.get("schema"),
        http_scheme="https" if auth else c.get("scheme", "http"),
        auth=auth,
    )


def _presto_session(connection: Mapping | None, loads) -> Session:
    _reject_loads(loads, "presto")
    return PrestoSession("presto", _presto_connect(_require_connection("presto", connection)))


def _databricks_connect(c: Mapping):
    """A databricks.sql connection from a ``databricks`` connection's fields."""
    try:
        from databricks import sql as databricks_sql
    except ImportError:
        raise RunnerUnavailable(
            "The databricks engine needs the 'databricks-sql-connector' package:"
            " pip install databricks-sql-connector"
        ) from None

    return databricks_sql.connect(
        server_hostname=c["server_hostname"],
        http_path=c["http_path"],
        access_token=c["access_token"],
        catalog=c.get("catalog"),
        schema=c.get("schema"),
        # The default, but for older accounts: an overflow is an error.
        session_configuration={"ANSI_MODE": "true"},
    )


def _databricks_session(connection: Mapping | None, loads) -> Session:
    _reject_loads(loads, "databricks")
    return DbapiSession(
        "databricks", _databricks_connect(_require_connection("databricks", connection))
    )


def _clickhouse_client(c: Mapping):
    """A clickhouse-connect client from a ``clickhouse`` connection's fields."""
    try:
        import clickhouse_connect
    except ImportError:
        raise RunnerUnavailable(
            "The clickhouse engine needs the 'clickhouse-connect' package:"
            " pip install clickhouse-connect"
        ) from None
    import uuid

    secure = c.get("scheme", "http") == "https"
    return clickhouse_connect.get_client(
        host=c["host"],
        port=int(c.get("port", 8443 if secure else 8123)),
        username=c.get("user", "default"),
        password=c.get("password", ""),
        database=c.get("database") or "default",
        secure=secure,
        session_id=f"synalog-{uuid.uuid4()}",
    )


class ClickHouseSession(Session):
    """ClickHouse over its HTTP interface (clickhouse-connect), in one server
    session: the settings a script's preamble sets hold for its later
    statements."""

    engine = "clickhouse"

    def __init__(self, connection: Mapping | None, loads=()):
        _reject_loads(loads, "clickhouse")
        self.client = _clickhouse_client(_require_connection("clickhouse", connection))

    def execute(self, statement: str) -> Result | None:
        if not _returns_rows(statement):
            self.client.command(statement)
            return None
        result = self.client.query(statement)
        return list(result.column_names), [tuple(row) for row in result.result_rows]

    def close(self) -> None:
        self.client.close()


def _returns_rows(statement: str) -> bool:
    """Whether a statement is a query: its first word, past comments."""
    body = "\n".join(line for line in statement.splitlines() if not line.lstrip().startswith("--")).lstrip()
    return body[:8].upper().startswith(("SELECT", "WITH", "VALUES", "SHOW", "DESC", "EXPLAIN", "("))


#: Run at connect time as the script's preamble: a step of a plan reads the
#: same SQL. A probe runs none — it creates nothing, not even session state.
_MYSQL_INIT_COMMAND = (
    "SET SESSION sql_mode = 'ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES',"
    " optimizer_switch = 'derived_condition_pushdown=off'"
)


def _mysql_connect(c: Mapping, init_command: str | None = None):
    """A pymysql connection from a ``mysql`` connection's fields."""
    try:
        import pymysql
    except ImportError:
        raise RunnerUnavailable(
            "The mysql engine needs the 'pymysql' package: pip install pymysql"
        ) from None
    return pymysql.connect(
        host=c["host"],
        port=int(c.get("port", 3306)),
        user=c["user"],
        password=c.get("password", ""),
        database=c["database"],
        autocommit=True,
        init_command=init_command,
        charset="utf8mb4",
        collation="utf8mb4_0900_bin",
    )


class MySQLSession(DbapiSession):
    """MySQL through PyMySQL, in one connection: the session settings a
    script's preamble sets (its SQL mode) hold for its later statements. A
    list or a record is JSON here, read back as Python values."""

    def __init__(self, connection: Mapping | None, loads=()):
        _reject_loads(loads, "mysql")
        c = _require_connection("mysql", connection)
        super().__init__("mysql", _mysql_connect(c, init_command=_MYSQL_INIT_COMMAND))

    def execute(self, statement: str) -> Result | None:
        result = super().execute(statement)
        if result is None:
            return None
        return result[0], decode_mysql_json(self.cur.description, result[1])


def decode_mysql_json(description, rows) -> list[tuple]:
    """`rows` with each value of a JSON column (a list, a record) decoded."""
    json_type = 245  # pymysql.constants.FIELD_TYPE.JSON
    json_cols = [i for i, col in enumerate(description) if col[1] == json_type]
    if not json_cols:
        return [tuple(r) for r in rows]
    decoded = []
    for row in rows:
        row = list(row)
        for i in json_cols:
            if isinstance(row[i], (str, bytes)):
                row[i] = json.loads(row[i])
        decoded.append(tuple(row))
    return decoded


def _bigquery_client(c: Mapping):
    """A BigQuery client from a ``bigquery`` connection's fields. The key file
    is GOOGLE_APPLICATION_CREDENTIALS, which the client reads itself; the
    connection names the project, dataset and location."""
    try:
        from google.cloud import bigquery
    except ImportError:
        raise RunnerUnavailable(
            "The bigquery engine needs the 'google-cloud-bigquery' package:"
            " pip install google-cloud-bigquery"
        ) from None
    project, location = c["project"], c.get("location")
    default_dataset = f"{project}.{c['dataset']}" if c.get("dataset") else None
    try:
        return bigquery.Client(
            project=project,
            location=location,
            default_query_job_config=(
                bigquery.QueryJobConfig(default_dataset=default_dataset) if default_dataset else None
            ),
        )
    except Exception as e:
        raise RunnerUnavailable(f"bigquery error ({type(e).__name__}: {e})") from None


class BigQuerySession(Session):
    """BigQuery through its client, which runs a multi-statement script as one
    job: the tables a script creates live in the dataset, so the steps of a
    plan see one another's."""

    engine = "bigquery"

    def __init__(self, connection: Mapping | None, loads=()):
        _reject_loads(loads, "bigquery")
        self.client = _bigquery_client(_require_connection("bigquery", connection))

    def run(self, script: str) -> Result:
        return self.execute(script) or ([], [])

    def execute(self, statement: str) -> Result | None:
        result = self.client.query(statement.rstrip("; \n")).result()
        if not result.schema:
            return None
        return [field.name for field in result.schema], [tuple(map(_inner_lists, row.values())) for row in result]

    def columns(self, table: str) -> list[tuple[str, str]]:
        """The columns of a table and their types, which the client gives
        without a query."""
        name = table.replace("`", "")
        if "." not in name:
            dataset = self.client.default_query_job_config.default_dataset
            name = f"{dataset.project}.{dataset.dataset_id}.{name}"
        return [(field.name, _bigquery_type(field)) for field in self.client.get_table(name).schema]


def _bigquery_type(field) -> str:
    """The SQL type of a field of BigQuery's client."""
    names = {"INTEGER": "INT64", "FLOAT": "FLOAT64", "BOOLEAN": "BOOL"}
    of = names.get(field.field_type, field.field_type)
    if of in ("RECORD", "STRUCT"):
        fields = list(field.fields)
        # A list in a list: see `_inner_lists`.
        inner = field.mode == "REPEATED" and [f.name for f in fields] == ["synalog_l"]
        of = _bigquery_type(fields[0]) if inner else "STRUCT<" + ", ".join(f"{f.name} {_bigquery_type(f)}" for f in fields) + ">"
    elif field.precision:
        of = f"{of}({field.precision}, {field.scale or 0})"
    return f"ARRAY<{of}>" if field.mode == "REPEATED" else of


def _inner_lists(value):
    """A value of BigQuery, where a list in a list is in a record of its own,
    as are the elements of a list that may hold a null, and a list that may be
    null."""
    if isinstance(value, dict):
        fields = {name: _inner_lists(v) for name, v in value.items()}
        return next(iter(fields.values())) if list(fields) in (["synalog_l"], ["synalog_v"]) else fields
    return [_inner_lists(v) for v in value] if isinstance(value, list) else value


def session(engine: str, connection: Mapping | None = None, loads=()) -> Session:
    """Open a session on `engine`. `connection` is the project's
    (``synalog.project.resolve``), which a remote engine needs; `loads` is a
    sequence of (table, path) pairs, each file loaded as a table in memory
    (local engines without a connection)."""
    if engine == "sqlite":
        return SqliteSession(loads, connection)
    if engine == "duckdb":
        return DuckDbSession(loads, connection)
    if engine == "psql":
        return PsqlSession(connection, loads)
    if engine == "trino":
        return _trino_session(connection, loads)
    if engine == "presto":
        return _presto_session(connection, loads)
    if engine == "databricks":
        return _databricks_session(connection, loads)
    if engine == "bigquery":
        return BigQuerySession(connection, loads)
    if engine == "clickhouse":
        return ClickHouseSession(connection, loads)
    if engine == "mysql":
        return MySQLSession(connection, loads)
    raise RunnerUnavailable(
        f"Engine '{engine}' has no local runner. Compile the program with"
        " synalog.compile and run the SQL with your own client."
    )


def probe(engine: str, connection: Mapping) -> None:
    """Prove the database answers: connect as the engine's session would — the
    same driver called with the same arguments — run SELECT 1, and close. No
    session setup (no aggregate, macro or session setting): a probe creates
    nothing on the server. A missing driver raises ``RunnerUnavailable``;
    driver and server errors propagate to the caller, which renders them."""
    c = _require_connection(engine, connection)
    if engine in ("duckdb", "sqlite"):
        with session(engine, c) as s:
            s.run("SELECT 1")
    elif engine == "psql":
        # A refused connection can otherwise hang for the TCP stack's timeout.
        conn = _psql_connect(c, connect_timeout=10)
        try:
            conn.execute("SELECT 1")
        finally:
            conn.close()
    elif engine in ("trino", "presto", "databricks", "mysql"):
        connect = {
            "trino": _trino_connect,
            "presto": _presto_connect,
            "databricks": _databricks_connect,
            "mysql": _mysql_connect,
        }[engine]
        conn = connect(c)
        try:
            conn.cursor().execute("SELECT 1")
        finally:
            conn.close()
    elif engine == "clickhouse":
        client = _clickhouse_client(c)
        try:
            client.query("SELECT 1")
        finally:
            client.close()
    elif engine == "bigquery":
        client = _bigquery_client(c)
        try:
            client.query("SELECT 1").result()
        finally:
            client.close()
    else:
        raise RunnerUnavailable(f"Engine '{engine}' has no local runner: its connection cannot be tested from here")


def run_sql(engine: str, sql: str, connection: Mapping | None = None, loads=()) -> Result:
    """Execute `sql` against `engine`, returning (column_names, rows) of its
    last statement that produced rows.

    `loads` is a sequence of (table, path) pairs; each file is loaded into
    the connection as a table before the script runs.
    """
    with session(engine, connection, loads) as s:
        return s.run(sql)


#: Past this many repetitions, a loop is not run without its convergence check.
UNROLLED_REPETITIONS = 1000


def run_plan(steps: list[dict], s: Session) -> Result:
    """Run the steps of a plan (``synalog.plan``) in a session; the rows of the
    last step.

    A loop runs its body again until its ``changed`` query returns 0 — the
    recursion has converged — or its repetitions are spent. When an engine
    cannot answer that query (a column type it cannot compare), a loop of
    ``UNROLLED_REPETITIONS`` at most runs every repetition instead: slower,
    the same rows; a longer one raises the engine's error.

    The steps read one state of the database (``Session.snapshot``): a
    source changed while the plan runs is read in one version only.
    """
    sweep_stale_tables(steps, s, getattr(s, "engine", ""))
    # A duck-typed session of the caller's has no snapshot: its statements
    # run as they come.
    getattr(s, "set_up", lambda _: None)(steps)
    with getattr(s, "snapshot", contextlib.nullcontext)():
        return _run_steps(steps, s)


# Between the models' rows, a row's parts and its values (src/clingo/outside.rs).
_ROWS, _PARTS, _VALUES = "\x1e", "\x1f", "\x1d"


def _models(plan: dict, asked: str, given: str, by: str, s: Session, running: tuple[str, ...]) -> str:
    """The models of a call of `Clingo`, as the text the plan reads them from.
    `asked` and `given` are the predicates of what the call is given, `by`
    the one whose rule makes it."""
    if asked in running:
        raise ValueError(
            "A recursion goes through Clingo, which only duckdb runs: compute the facts given to Clingo without its models"
        )
    arguments = plan | {"limit": None, "offset": None, "pattern": None, "assertion": None}
    names, facts = (
        _run_steps(_synalog.plan(**arguments | {"predicate": p}), s, (*running, asked))[1] for p in (asked, given)
    )
    read = [
        {"predicate": predicate, "args": args.split(_VALUES) if int(size) else []} for predicate, args, size in facts
    ]
    if any(len(fact["args"]) != int(size) for fact, (_, _, size) in zip(read, facts)):
        raise ValueError(
            "A fact given to Clingo holds a null or a control character (U+001D): leave the row out, or clean it (Coalesce, Replace)"
        )
    models = _synalog.clingo(plan["source"], by, [name for (name,) in names], read, import_root=plan["import_root"])
    rows = [
        (str(i), str(place), fact["predicate"], str(len(fact["args"])), _VALUES.join(fact["args"]))
        for i, model in enumerate(models)
        for place, fact in enumerate(model)
    ]
    if any(_ROWS in part or _PARTS in part for row in rows for part in row):
        raise ValueError("A text given to Clingo holds a control character (U+001E or U+001F): remove it (Replace)")
    if not all(models):
        raise ValueError("Clingo found a model without any row, which only duckdb can give back: give it a predicate that always has one")
    return _ROWS.join(_PARTS.join(row) for row in rows)


def _run_steps(steps: list[dict], s: Session, running: tuple[str, ...] = ()) -> Result:
    result: Result = ([], [])
    try:
        getattr(s, "take_turns", lambda _: None)(steps)
        for step in steps:
            if step["kind"] == "models":
                plan = step["plan"]
                found = {i: _models(plan, asked, given, by, s, running) for i, asked, given, by in step["calls"]}
                result = _run_steps(_synalog.plan(**plan | {"models": (plan["models"] or {}) | found}), s, running)
            elif step["kind"] == "clingo":
                s.add_clingo(step["source"], step["import_root"])
            elif step["kind"] in ("setup", "sql"):
                if _has_code(step["sql"]):
                    result = s.run(step["sql"])
            else:
                check = True
                for _ in range(step["repetitions"]):
                    if check:
                        try:
                            with getattr(s, "savepoint", contextlib.nullcontext)():
                                changed = s.run(step["changed"])[1]
                        except Exception:  # noqa: BLE001 - see the docstring
                            if step["repetitions"] > UNROLLED_REPETITIONS:
                                raise
                            check = False
                        else:
                            if changed and int(changed[0][0] or 0) == 0:
                                break
                    for statement in step["body"]:
                        s.run(statement)
    finally:
        _drop_working_tables(steps, s)
    return result


# The tables a plan computes into synalog's own schemas (temporary tables on
# PostgreSQL; on Trino and Presto, `synalog_home` is in a catalog of the same
# name): the steps of a recursion, grounded predicates.
_WORKING_TABLE = re.compile(r"CREATE TABLE ((?:synalog_home\.)?(?:synalog_home|pg_temp)\.\w+)", re.IGNORECASE)


# A table that stays on PostgreSQL: a grounded predicate's.
_PSQL_LASTING_TABLE = re.compile(r'CREATE TABLE (synalog_home\.(?:\w+|"(?:[^"]|"")+"))', re.IGNORECASE)

# A table of a run, in a schema every session shares: its name ends with the
# run's tag, `_r`, the time the run started (Unix seconds, 7 digits in base
# 36) and 6 more digits (`run_tag` in src/python.rs).
_TAGGED_TABLE = re.compile(r"^(?:\w+\.)*(\w+)_r([0-9a-z]{7})[0-9a-z]{6}$", re.IGNORECASE)

# A run's tables are dropped when it ends; those of a run killed before its
# end are dropped by a later run once they are this old (no run lasts a day).
STALE_AFTER_SECONDS = 24 * 3600

# The tables of a schema, by engine: their name is the first column (Spark
# and Databricks list the schema first: `namespace`/`database`, `tableName`).
_LIST_TABLES = {
    "trino": ("SHOW TABLES FROM {schema}", 0),
    "presto": ("SHOW TABLES FROM {schema}", 0),
    "databricks": ("SHOW TABLES IN {schema}", 1),
    "bigquery": ("SELECT table_name FROM {schema}.INFORMATION_SCHEMA.TABLES", 0),
    "clickhouse": ("SHOW TABLES FROM {schema}", 0),
    "mysql": ("SHOW TABLES FROM {schema}", 0),
}


def sweep_stale_tables(steps: list[dict], s: Session, engine: str, now: float | None = None) -> list[str]:
    """Drop the tables killed runs left in the schemas this plan writes its
    tables in (a grounded table that stays included, PostgreSQL's temporary
    ones not), older than ``STALE_AFTER_SECONDS``; the tables dropped.

    A run drops its own tables when it ends (``_drop_working_tables``); a run
    killed first cannot. Best effort: a table it cannot list or drop stays,
    and the plan runs regardless."""
    if engine not in _LIST_TABLES:
        return []
    texts = [t for step in steps for t in _texts(step)]
    schemas = {
        t.rsplit(".", 1)[0] for text in texts for t in _WORKING_TABLE.findall(text) if not t.lower().startswith("pg_temp.")
    }
    query, column = _LIST_TABLES[engine]
    deadline = (time.time() if now is None else now) - STALE_AFTER_SECONDS
    dropped = []
    for schema in sorted(schemas):
        try:
            names = [row[column] for row in s.run(query.format(schema=schema))[1]]
        except Exception:  # noqa: BLE001 - the schema may not exist yet
            continue
        for name in names:
            m = _TAGGED_TABLE.match(str(name))
            if m and int(m.group(2), 36) < deadline:
                try:
                    s.run(f"DROP TABLE IF EXISTS {schema}.{name}")
                    dropped.append(f"{schema}.{name}")
                except Exception:  # noqa: BLE001 - best effort
                    pass
    return dropped


def _texts(step: dict) -> list[str]:
    """The SQL of a step: its statements, a loop's body."""
    return [step.get("sql", ""), *step.get("body", [])]


def _drop_working_tables(steps: list[dict], s: Session) -> None:
    """Drop the tables the run computed with in synalog's schemas, so a run
    leaves nothing behind (on Presto's memory connector they filled the
    heap): its own, named with its tag or PostgreSQL's temporary ones. A
    table of the program's own `@Ground`, named after its predicate, stays."""
    texts = [t for step in steps for t in _texts(step)]
    for table in dict.fromkeys(t for text in texts for t in _WORKING_TABLE.findall(text)):
        if not (_TAGGED_TABLE.match(table) or table.lower().startswith("pg_temp.")):
            continue
        try:
            s.run(f"DROP TABLE IF EXISTS {table}")
        except Exception:  # noqa: BLE001 - best effort: the rows are already read
            pass
