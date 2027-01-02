"""What `verify` says of random programs on random databases, against the search
for counterexamples itself.

The programs and the databases are those of test_proofs.py, but the tables hold
any type here, what a proof takes for granted or not: `verify` is to notice.
`SYNALOG_PROOF_PROGRAMS` sets how many programs are tried.
"""

from __future__ import annotations

import collections
import os
import random

import synalog
from synalog.column_types import types_held
from synalog.verifying import LIMIT

from test_proofs import ENGINES, TABLES, NoSuchDatabase, Program, database, declared

DATABASES = 3
#: As a proof says what it assumes.
INTEGERS = [f"{table}.{column} holds 64-bit integers" for table, columns in TABLES.items() for column in columns if column != "s"]


def searched(source: str, found: dict, engine: str, session) -> str:
    """What the data says of an assertion, by its own query."""
    try:
        types = types_held(source, engine, session)
        # Of a query that fails on some row, a limit may stop it before: that of `verify`.
        sql = synalog.counterexamples(source, found["predicate"], found["name"], limit=LIMIT + 1, engine=engine, types=types)
        return "violated" if session.run(sql)[1] else "holds"
    except Exception:  # noqa: BLE001 - an overflow or a cast: no answer
        return "error"


def test_verify_says_what_the_search_finds():
    rng = random.Random(int(os.environ.get("SYNALOG_PROOF_SEED", 0)))
    programs = int(os.environ.get("SYNALOG_PROOF_PROGRAMS", 60))
    sessions = {engine: open_session() for engine, open_session in ENGINES.items()}
    said: collections.Counter = collections.Counter()
    while programs:
        source = Program(rng).source
        try:
            if synalog.check(source, assertions=False)[0]:
                continue
        except ValueError:
            continue
        programs -= 1
        for engine, session in sessions.items():
            for _ in range(DATABASES):
                # What proofs take for granted holds of few databases of any types.
                holding = INTEGERS if rng.random() < 0.5 else []
                try:
                    # Sometimes a database that is not as the program declares.
                    database(rng, session, engine, holding, declared(source) if rng.random() < 0.7 else {})
                except NoSuchDatabase:
                    database(rng, session, engine, [], {})
                verified = synalog.verify(source, engine=engine, open_session=session)
                assert verified["assertions"]
                for found in verified["assertions"]:
                    data = searched(source, found, engine, session)
                    # What is proved is not run: a query without an answer has no wrong one.
                    agrees = found["status"] == data or (found["status"] == "proved" and data != "violated")
                    tables = {t: session.conn.execute(f"SELECT * FROM {t}").fetchall() for t in "tu"}
                    assert agrees, f"{found}\nthe search on {engine}: {data}\n{verified['types']}\n{source}\n{tables}"
                    said[found["status"]] += 1
                said["wrong types"] += bool(verified["types"]["wrong"])
    # It says something only if each answer is given.
    assert all(said[answer] for answer in ("proved", "holds", "violated", "wrong types")), said
    print(said)
