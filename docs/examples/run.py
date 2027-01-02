#!/usr/bin/env python3
"""Run every documentation example and capture its output.

Each folder holding a ``synalog.toml`` is a project, laid out as every
Synalog project is: ``tables/``, ``entities/``, ``relationships/`` and
``rules/``, one predicate per
file named in its front matter, and its data in ``data/<table>.csv``. Every file
is checked, then its predicate runs on an in-memory DuckDB holding the data;
the results go to ``<project>.log``.

Each ``.l`` file in this directory is a self-contained Synalog program with a
small header:

    # run: Pred1, Pred2     predicates to compile and execute (DuckDB)
    # load: file.csv as T   load a CSV from this directory into DuckDB
                            table T before executing the predicates
    # expect-errors         the program is intentionally invalid; assert that
                            check() reports errors and log them instead

For every example the script:

1. validates the program with ``synalog.check()``,
2. compiles each ``# run:`` predicate with ``synalog.compile()``,
3. executes the generated SQL in an in-memory DuckDB,
4. writes the combined, unedited output to ``<name>.log``.

The docs include both the ``.l`` source and the ``.log`` via pymdownx
snippets, so the examples shown on the site are guaranteed to run.

Usage:  python3 docs/examples/run.py [name ...]
Exits non-zero if any example fails to validate, compile or execute.
"""

import re
import sys
from pathlib import Path

import duckdb
import synalog

HERE = Path(__file__).parent


def parse_header(source: str) -> tuple[list[str], list[tuple[str, str]], bool]:
    predicates: list[str] = []
    loads: list[tuple[str, str]] = []
    expect_errors = False
    for line in source.splitlines():
        if m := re.match(r"#\s*run:\s*(.+)", line):
            predicates += [p.strip() for p in m.group(1).split(",") if p.strip()]
        if m := re.match(r"#\s*load:\s*(\S+)\s+as\s+(\w+)\s*$", line):
            loads.append((m.group(1), m.group(2)))
        if re.match(r"#\s*expect-errors\s*$", line):
            expect_errors = True
    return predicates, loads, expect_errors


def format_table(columns: list[str], rows: list[tuple]) -> str:
    cells = [[("" if v is None else str(v)) for v in row] for row in rows]
    widths = [
        max(len(col), *(len(r[i]) for r in cells)) if cells else len(col)
        for i, col in enumerate(columns)
    ]
    def fmt(row):
        return "| " + " | ".join(v.ljust(w) for v, w in zip(row, widths)) + " |"
    lines = [fmt(columns), "|" + "|".join("-" * (w + 2) for w in widths) + "|"]
    lines += [fmt(r) for r in cells]
    lines.append(f"({len(rows)} row{'s' if len(rows) != 1 else ''})")
    return "\n".join(lines)


def run_example(path: Path) -> str:
    """The log of an example: its check, then the SQL and the rows of its predicates."""
    source = path.read_text()
    predicates, loads, expect_errors = parse_header(source)
    out: list[str] = [f"$ synalog.check('{path.name}')"]

    errors, _ = synalog.check(source)
    if expect_errors:
        if not errors:
            raise AssertionError(f"{path.name}: expected check() errors, got none")
        out += [f"{len(errors)} error(s) found:"]
        out += [f"  - {e}" for e in errors]
        return "\n".join(out) + "\n"
    if errors:
        raise AssertionError(f"{path.name}: check() failed: {errors}")
    out += ["No errors found."]
    if not predicates:
        raise AssertionError(f"{path.name}: no '# run:' header")

    conn = duckdb.connect()
    for filename, table in loads:
        csv_path = HERE / filename
        conn.execute(
            f"CREATE TABLE {table} AS SELECT * FROM read_csv('{csv_path}')"
        )
        count = conn.execute(f"SELECT count(*) FROM {table}").fetchone()[0]
        out += ["", f"-- Loaded {filename} into DuckDB table {table} ({count} rows)"]
    for predicate in predicates:
        sql = synalog.compile(source, predicate)
        # The Today/Now built-in concepts are inlined per dialect by the
        # compiler, so no runtime table needs to be created here.
        result = conn.execute(sql)
        rows = result.fetchall()
        columns = [d[0] for d in result.description]
        out += ["", f"$ synalog.compile('{path.name}', '{predicate}')", sql.strip()]
        out += ["", f"-- Executed on DuckDB:", format_table(columns, rows)]
    conn.close()

    return "\n".join(out) + "\n"


FOLDERS = ("tables", "entities", "relationships", "rules")


def run_project(folder: Path) -> str:
    """The log of a project: every file checked and run, in the order of its folders."""
    conn = duckdb.connect()
    out: list[str] = []
    for csv_path in sorted((folder / "data").glob("*.csv")):
        conn.execute(f"CREATE TABLE {csv_path.stem} AS SELECT * FROM read_csv('{csv_path}')")
        count = conn.execute(f"SELECT count(*) FROM {csv_path.stem}").fetchone()[0]
        out.append(f"-- Loaded data/{csv_path.name} into DuckDB table {csv_path.stem} ({count} rows)")
    for kind in FOLDERS:
        for path in sorted((folder / kind).glob("*.l")):
            source = path.read_text()
            relative = path.relative_to(folder)
            errors, _ = synalog.check(source, import_root=[str(folder)], assertions=False)
            if errors:
                raise AssertionError(f"{relative}: check() failed: {errors}")
            name = re.search(r"^name:\s*(\w+)", synalog.front_matter(source) or "", re.M)
            if not name:
                raise AssertionError(f"{relative}: no name in its front matter")
            result = conn.execute(synalog.compile(source, name.group(1), import_root=[str(folder)]))
            rows = result.fetchall()
            columns = [d[0] for d in result.description]
            out += ["", f"$ synalog {relative} run {name.group(1)}", format_table(columns, rows)]
    conn.close()
    return "\n".join(out) + "\n"


def main() -> int:
    names = sys.argv[1:]
    files = sorted(
        p for p in HERE.glob("*.l") if not names or p.stem in names
    )
    projects = sorted(
        p.parent for p in HERE.glob("*/synalog.toml") if not names or p.parent.name in names
    )
    if not files and not projects:
        print("no examples found", file=sys.stderr)
        return 1
    failed = 0
    for path in files:
        try:
            path.with_suffix(".log").write_text(run_example(path))
            print(f"ok   {path.name}")
        except Exception as exc:  # noqa: BLE001 - report and keep going
            print(f"FAIL {path.name}: {exc}")
            failed += 1
    for folder in projects:
        try:
            folder.with_suffix(".log").write_text(run_project(folder))
            print(f"ok   {folder.name}/")
        except Exception as exc:  # noqa: BLE001 - report and keep going
            print(f"FAIL {folder.name}/: {exc}")
            failed += 1
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
