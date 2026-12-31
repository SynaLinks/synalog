# License Apache 2.0: (c) 2025-2026 Yoan Sallami (Synalinks Team)

"""Verifying a program's assertions: each is proved from the rules, or else
its counterexamples are looked for in the database.

A proof says nothing of a database whose columns hold other types than it
takes for granted, or where an assertion it relies on is violated: both are
looked at here before an assertion is said to be proved.
"""

from __future__ import annotations

import os
from collections.abc import Collection, Iterator

from . import column_types
from ._synalog import assertions, check as check_program, check_seconds, plan, prove
from .checking import refuted_types, resolve_connection
from .runners import DUCKDB_ARRAY_CONCAT_AGG, Session, run_plan, session

#: Counterexamples given of a violated assertion.
LIMIT = 5
#: The time Z3 may take for each assertion.
PROOF_SECONDS = 2.0


def check_limit(limit: int) -> None:
    """Raise ValueError unless `limit` is a number of counterexamples to give."""
    if not isinstance(limit, int) or limit < 1:
        raise ValueError(f"limit must be a whole number, 1 or more, not {limit!r}: give the counterexamples wanted of each assertion")


def stated(source: str, engine: str, import_root: list[str] | None = None, predicates: Collection[str] = ()) -> list[dict]:
    """The assertions of a program, or of `predicates`, each of which has one."""
    if isinstance(predicates, str):
        raise ValueError(f"predicates is a list of names, not a text: write [{predicates!r}]")
    every = assertions(source, engine=engine, import_root=import_root)
    if unknown := set(predicates) - {assertion["predicate"] for assertion in every}:
        asserted = sorted({assertion["predicate"] for assertion in every})
        where = (
            f"the predicates with one are {', '.join(asserted)}; name one of them"
            if asserted
            else "the program states no @Assert; add one, or leave the predicates out"
        )
        raise ValueError(f"No assertion for {', '.join(sorted(unknown))}: {where}")
    return [assertion for assertion in every if not predicates or assertion["predicate"] in predicates]


def results(
    source: str,
    engine: str,
    s: Session,
    checked: list[dict],
    typed: bool,
    import_root: list[str] | None = None,
    limit: int = LIMIT,
    seconds: float = PROOF_SECONDS,
) -> Iterator[dict]:
    """The result of each assertion of `checked`, as `verify` gives it, one at
    a time. `typed` is whether the declared types are the database's: the SQL
    and the proofs take them for true, so nothing is proved when they are not."""
    types = column_types.types_held(source, engine, s, import_root)
    proofs: dict[str, dict] = {}
    ran: dict[str, tuple] = {}

    def proof(label: str) -> dict:
        """The proof of an assertion, each assertion it takes that is proved
        in turn replaced by what that proof takes: what is left, only the data
        confirms."""
        if label not in proofs:
            predicate, _, name = label.rpartition(".")
            found = prove(source, predicate, name, engine=engine, import_root=import_root, seconds=seconds, types=types)
            given, assumed = set(), set(zip(found["assuming"], ((kind, tuple(columns)) for kind, columns in found["types"])))
            for axiom in found["given"]:
                below = proof(axiom)
                given |= set(below["given"]) if below["proved"] else {axiom}
                assumed |= set(zip(below["assuming"], below["types"]))
            assumed = sorted(assumed)
            proofs[label] = found | {
                "given": sorted(given),
                "assuming": [said for said, _ in assumed],
                "types": [types for _, types in assumed],
            }
        return proofs[label]

    def search(label: str, rows: int) -> tuple:
        """The columns and `rows` counterexamples at most of an assertion."""
        predicate, _, name = label.rpartition(".")
        steps = plan(source, predicate, limit=rows, engine=engine, import_root=import_root, assertion=name, types=types)
        return run_plan(steps, s)

    def counterexamples(label: str) -> tuple:
        """Those of an assertion, searched once: it may be an axiom of others.
        One row past the limit tells whether there are more."""
        if label not in ran:
            ran[label] = search(label, limit + 1)
        return ran[label]

    def result(label: str) -> dict:
        found = proof(label)
        proved, detail, broken, text = found["proved"], found["detail"], [], False
        if proved and not typed:
            proved, detail = False, "the declared types are not all those of the database"
        if proved:
            refuted, text = refuted_types(found, s)
            proved, detail = not refuted, refuted
        if proved:
            broken = [axiom for axiom in found["given"] if counterexamples(axiom)[1]]
        if proved and not broken and not text:
            # No row is read, but a table or a column that is missing is an error.
            search(label, 0)
            return {"status": "proved", "given": found["given"], "detail": None}
        columns, rows = counterexamples(label)
        if broken:
            detail = f"it follows from {' and '.join(found['given'])}: fix {' and '.join(broken)} first"
        elif proved and rows:
            relies = " and ".join([*(f"{axiom} holds" for axiom in found["given"]), *found["assuming"]])
            cause = "a column of text has a collation, or the proof is wrong" if text else "the proof is wrong"
            detail = f"yet it was proved{f' where {relies}' if relies else ''}: {cause}; report a wrong proof as a bug of Synalog"
        elif rows:
            detail = None  # the counterexamples say it
        elif proved:
            detail = "the proof compares texts, and their collation is not known"
        return {
            "status": "violated" if rows else "holds",
            "detail": detail,
            "columns": columns if rows else [],
            "rows": rows[:limit],
            "more": len(rows) > limit,
        }

    nothing = {"given": [], "columns": [], "rows": [], "more": False}
    for assertion in checked:
        if assertion["status"] != "unchecked":  # nothing can be run
            yield assertion | nothing
            continue
        try:
            found = result(f"{assertion['predicate']}.{assertion['name']}")
        # Each driver has its own exceptions; the other assertions still have
        # their results.
        except Exception as e:  # noqa: BLE001
            found = {"status": "error", "detail": str(e) if isinstance(e, ValueError) else f"{type(e).__name__}: {e}"}
        yield assertion | nothing | found


def verify(
    source: str,
    predicates: Collection[str] = (),
    engine: str | None = None,
    project: str | os.PathLike | None = None,
    import_root: list[str] | None = None,
    limit: int = LIMIT,
    seconds: float = PROOF_SECONDS,
    loads=(),
    open_session: Session | None = None,
) -> dict:
    """Verify the assertions of a program, or of `predicates`, on its database,
    as ``synalog program.l verify`` does.

    Returns ``{"types": ..., "assertions": [...]}``. `types` compares the
    declared types with the database's: how many are `matching`, and a message
    for each that is `wrong` or `unknown`. Each assertion has what
    `assertions` gives of it, its `status` being:

    - ``proved``: the rules guarantee it, as long as the assertions `given`,
      which the data confirmed, hold and the columns keep their types;
    - ``holds``: the data has no counterexample; `detail` says why there is
      no proof;
    - ``violated``: `rows`, of the names in `columns`, are `limit`
      counterexamples at most, and `more` whether there are others;
    - ``error``: it could not be run, and `detail` says why;
    - ``pending`` or ``unsupported``, as `assertions` says.

    The database is found as `execute` finds it, or is that of
    `open_session`, a `synalog.runners.Session` which is left open, and which
    no other thread uses meanwhile; `loads` are for the former. Z3 takes
    `seconds` at most for each assertion. Raises ValueError on an invalid
    program, a `limit` below 1 or `seconds` that are no positive number, and
    the driver's errors when there is no connection.
    """
    check_limit(limit)
    check_seconds(seconds)
    if open_session is not None and loads:
        raise ValueError("loads are files for the session verify opens: load them as tables of open_session yourself, or leave open_session out")
    if open_session is None:
        resolved, connection = resolve_connection(source, engine, project, import_root)
    else:
        resolved, connection = engine or open_session.engine, None
    # An invalid program connects to nothing.
    errors, _ = check_program(source, engine=resolved, import_root=import_root)
    if errors:
        raise ValueError("\n".join(errors))
    checked = stated(source, resolved, import_root, predicates)
    if open_session is None:
        with session(resolved, connection, loads) as s:
            return _verified(source, resolved, s, connection, checked, import_root, predicates, limit, seconds)
    if resolved == "duckdb":
        open_session.run(DUCKDB_ARRAY_CONCAT_AGG)
    return _verified(source, resolved, open_session, connection, checked, import_root, predicates, limit, seconds)


def _verified(source, engine, s, connection, checked, import_root, predicates, limit, seconds) -> dict:
    matching, wrong, unknown = column_types.compare(source, engine, s, connection, import_root, predicates)
    return {
        "types": {"matching": matching, "wrong": wrong, "unknown": unknown},
        "assertions": list(results(source, engine, s, checked, not (wrong or unknown), import_root, limit, seconds)),
    }
