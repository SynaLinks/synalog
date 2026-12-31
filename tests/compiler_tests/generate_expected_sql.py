#!/usr/bin/env python3
"""Generate expected SQL golden files for compiler tests using Python Logica.

Layout: canonical engine-independent sources live in fixtures/*.l; each
engine directory holds the golden .sql files plus optional .l overrides for
programs that genuinely differ on that engine (and engine-only fixtures).

For each fixture without a golden, compiles the last user-defined predicate
with the target engine and writes the SQL to <engine>/<test_name>.sql.

A golden that exists is never overwritten: many are synalog's own, deviating
from upstream on purpose (see DEVIATIONS.md). The script says which of them
upstream compiles to another SQL. To take upstream's SQL again, delete the
golden first; to write synalog's, see SYNALOG_BLESS in docs/development.md.

Usage:
    python3 generate_expected_sql.py

Requires the logica package (GitHub main, see DEVIATIONS.md / project notes):
    pip install logica
"""

import concurrent.futures
import glob
import os
import re
import signal
import sys

SCRIPT_DIR = os.path.dirname(os.path.abspath(__file__))

# Set up import path for Logica imports BEFORE importing logica
os.environ['LOGICAPATH'] = SCRIPT_DIR
os.chdir(SCRIPT_DIR)

from logica.parser_py import parse as logica_parse
from logica.compiler import universe

ENGINES = ["sqlite", "duckdb", "psql", "bigquery", "trino", "presto", "databricks"]


def last_predicate(rules, source):
    """The predicate of the last rule the fixture itself writes — same
    convention as the Rust golden tests (tests/common/mod.rs), which explain
    it: by the position of each rule's text (`full_text`) in the source."""
    last, last_position = None, 0
    for r in rules:
        name = r.get('head', {}).get('predicate_name')
        if name == '@Make':
            name = made_predicate(r['head'])
        position = source.find(r.get('full_text', '\0'))
        if position >= last_position and name and not name.startswith(('@', '_')):
            last, last_position = name, position
    return last


def made_predicate(head):
    """The predicate an `@Make` head (`F := G(...)`) defines: its first argument."""
    try:
        value = head["record"]["field_value"][0]["value"]
        return value.get("expression", value)["literal"]["the_predicate"]["predicate_name"]
    except (KeyError, IndexError, TypeError):
        return None


class TimeoutError(Exception):
    pass


def _timeout_handler(signum, frame):
    raise TimeoutError("Compilation timed out")


def _with_engine(source, engine):
    """An @Engine line first, which upstream Logica reads its engine from
    (synalog takes it as an argument), after the YAML front matter when the
    file opens with one (front matter must open the file)."""
    annotation = '@Engine("{}");\n'.format(engine)
    lines = source.splitlines(keepends=True)
    if lines and lines[0].rstrip() == '---':
        for i, line in enumerate(lines[1:], 1):
            if line.rstrip() == '---':
                return ''.join(lines[:i + 1]) + annotation + ''.join(lines[i + 1:])
    return annotation + source


def fixture_stems(engine):
    """Canonical fixture stems plus the engine's overrides/engine-only fixtures."""
    stems = set()
    for pattern in ("fixtures/*.l", f"{engine}/*.l"):
        for path in glob.glob(pattern):
            stems.add(os.path.splitext(os.path.basename(path))[0])
    return sorted(stems)


def fixture_source(engine, stem):
    """Engine-specific override wins over the canonical fixture."""
    override = os.path.join(engine, f"{stem}.l")
    if os.path.exists(override):
        return override
    return os.path.join("fixtures", f"{stem}.l")


# Upstream Logica emits `logica_home` / `logica_value` / `logicarecord…`
# and no banner; synalog renames the brand and prepends an authorship header.
# Rewrite the upstream output so regenerated goldens match synalog's.
_HEADER = (
    "-- Compiled by SynaLog: logic programming for AI agents\n"
    "-- SPDX-License-Identifier: Apache-2.0\n\n"
)

def _rebrand(sql, engine=None):
    for a, b in (("logicarecord", "synalogrecord"), ("logica_home", "synalog_home"),
                 ("logica_test", "synalog_home"), ("logica_value", "synalog_value"),
                 ("logica_step", "synalog_step"), ("-- Logica type:", "-- Synalog type:")):
        sql = sql.replace(a, b)
    if engine == "duckdb":
        # DuckDB deprecated the single-arrow lambda; emit `lambda x: body`.
        sql = re.sub(r"(\b\w+) -> ", r"lambda \1: ", sql)
    return _HEADER + sql


# What sets an engine up before the query, in upstream's words or synalog's.
_SETUP = re.compile(r"--|drop type|create (schema|type|sequence)|set |DO \$\$", re.IGNORECASE)


def _query(sql):
    """The SQL without what synalog writes otherwise for every program: the
    setup, the names of record types, the casts of lists, NULLS LAST, the
    E'...' texts, the numbers of variables and the order of conditions."""
    lines, in_do = [], False
    for line in sql.splitlines():
        text = line.strip()
        in_do = in_do or text == "DO $$"
        if not (in_do or _SETUP.match(text)):
            lines.append(line)
        in_do = in_do and text != "END $$;"
    sql = "\n".join(lines).replace(" NULLS LAST", "")
    sql = re.sub(r"\bE'", "'", sql)
    sql = re.sub(r"::\w+\[\]", "", sql)
    sql = re.sub(r"(::)?(synalog_home\.)?synalogrecord\d+", "rec", sql)
    numbers = {}
    sql = re.sub(r"\bx_\d+\b", lambda m: numbers.setdefault(m[0], f"x_{len(numbers)}"), sql)
    return sorted(re.split(r"\s+AND\s+|\s+", sql))


def generate_for_file(l_path, engine, timeout=30):
    """Try to compile a .l file. Returns (predicate, sql) or error tuple."""
    source = open(l_path).read()
    source = _with_engine(source, engine)

    old_handler = signal.signal(signal.SIGALRM, _timeout_handler)
    signal.alarm(timeout)
    try:
        parsed = logica_parse.ParseFile(source)['rule']

        pred = last_predicate(parsed, source)
        if pred is None:
            return None
        program = universe.LogicaProgram(parsed, user_flags={})
        sql = program.FormattedPredicateSql(pred)
        return (pred, sql)
    except TimeoutError:
        return ("timeout", None)
    except Exception as e:
        return ("error", str(e))
    finally:
        signal.alarm(0)
        signal.signal(signal.SIGALRM, old_handler)


def process_engine(engine):
    """Generate goldens for all of an engine's fixtures. Returns the stats,
    the errors and the log, printed once the engine is done (the engines run
    side by side)."""
    stems = fixture_stems(engine)
    log = [f"\n=== Processing {engine} ({len(stems)} fixtures) ==="]

    stats = {"written": 0, "same": 0, "kept": 0, "timeout": 0, "no_pred": 0, "error": 0}
    errors = {}

    for stem in stems:
        # Synalog refuses the program on some engine, which then has no golden.
        if "# Expected Message" in open(fixture_source(engine, stem)).read():
            continue

        result = generate_for_file(fixture_source(engine, stem), engine)

        if result is None:
            stats["no_pred"] += 1
            log.append(f"  {stem}... " + "SKIP (no predicates)")
            continue
        if result[0] == "timeout":
            stats["timeout"] += 1
            log.append(f"  {stem}... " + "SKIP (timeout)")
            continue
        if result[0] == "error":
            stats["error"] += 1
            errors[stem] = result[1]
            log.append(f"  {stem}... " + f"ERROR: {result[1][:60]}...")
            continue

        pred, sql = result
        sql = _rebrand(sql, engine)
        try:
            with open(os.path.join(engine, f"{stem}.sql"), 'x') as f:
                f.write(sql)
        except FileExistsError as existing:
            same = _query(open(existing.filename).read()) == _query(sql)
            stats["same" if same else "kept"] += 1
            log.append(f"  {stem}... " + ("SAME" if same else "KEPT (upstream's SQL is another, see DEVIATIONS.md)"))
            continue

        stats["written"] += 1
        log.append(f"  {stem}... " + f"WRITTEN ({pred})")

    return stats, errors, log


def main():
    print("Generating expected SQL for compiler tests...")

    all_stats = {}
    all_errors = {}

    # Each engine's goldens are independent: compile them side by side.
    engines = [e for e in ENGINES if os.path.isdir(os.path.join(SCRIPT_DIR, e))]
    with concurrent.futures.ProcessPoolExecutor(max_workers=len(engines)) as pool:
        for engine, (stats, errors, log) in zip(engines, pool.map(process_engine, engines)):
            print("\n".join(log))
            all_stats[engine] = stats
            all_errors[engine] = errors

    print(f"\n{'='*50}")
    print("SUMMARY")
    print(f"{'='*50}")

    for engine, stats in all_stats.items():
        total = sum(stats.values())
        print(f"\n{engine.upper()}:")
        print(f"  Written:     {stats['written']}/{total}")
        print(f"  Same:        {stats['same']}/{total}")
        print(f"  Kept:        {stats['kept']}/{total}")
        print(f"  Timeout:     {stats['timeout']}/{total}")
        print(f"  No predicate:{stats['no_pred']}/{total}")
        print(f"  Errors:      {stats['error']}/{total}")

        if all_errors.get(engine):
            print(f"\n  Errors detail:")
            for name, err in all_errors[engine].items():
                print(f"    - {name}: {err[:80]}")



if __name__ == "__main__":
    main()
