"""A PostgreSQL column of an array of arrays (`int[][]`) is a list of lists, as
on the other engines, whether the program declares it, reads it as one, or only
the database says so."""

from __future__ import annotations

import pytest

import synalog
from synalog.column_types import compare, types_held
from synalog.runners import run_plan

pytestmark = pytest.mark.engine("psql")

TABLE = """
DROP TABLE IF EXISTS grids;
CREATE TABLE grids (i int, x int[][], f float8[][], s text[][], flat int[]);
INSERT INTO grids VALUES
  (1, '{{1,2},{3,4}}', '{{0.1,0.2}}', '{{a,b},{c,NULL}}', '{1,2}'),
  (2, '{}', NULL, NULL, '{}'),
  (3, NULL, NULL, NULL, NULL);
"""
READ = "G(i:, x:, f:, s:, flat:) :- grids(i:, x:, f:, s:, flat:);\n"
DECLARED = READ[:-2] + ", x ~ [[Int]], f ~ [[Float]], s ~ [[Str]], flat ~ [Int];\n"

CASES = {
    "the column": ("Q(x:) :- G(i: 1, x:);", [([[1, 2], [3, 4]],)]),
    "Size": ("Q(i:, n: Size(x)) :- G(i:, x:);", [(1, 2), (2, 0), (3, None)]),
    "Element": ("Q(y: Element(Element(x, 1), 0)) :- G(i: 1, x:);", [(3,)]),
    "x in l": ("Q(n: Size(y)) :- G(x:), y in x;", [(2,), (2,)]),
    "floats": ("Q(y: Element(Element(f, 0), 1)) :- G(i: 1, f:);", [(0.2,)]),
    "texts": ("Q(y: Element(s, 1)) :- G(i: 1, s:);", [(["c", None],)]),
    "a flat list": ("Q(n: Size(flat)) :- G(i: 1, flat:);", [(2,)]),
    "a list of numbers": ("Q(y:) :- G(i: 1, flat:), y in flat;", [(1,), (2,)]),
}


@pytest.fixture
def session(runner_for):
    runner = runner_for("psql")
    runner.setup(TABLE)
    session = runner.session()
    yield session
    session.close()
    runner.setup("DROP TABLE grids")


@pytest.mark.parametrize("read", CASES)
@pytest.mark.parametrize("known", ["declared", "by the database"])
def test_a_stored_grid(known, read, session):
    source, expected = CASES[read]
    source = (DECLARED if known == "declared" else READ) + source
    types = None if known == "declared" else types_held(source, "psql", session)
    got = run_plan(synalog.plan(source, "Q", engine="psql", types=types), session)[1]
    assert sorted((tuple(r) for r in got), key=repr) == expected


def test_its_declaration_is_the_database_s(session):
    assert compare(DECLARED + "Q(x:) :- G(x:);", "psql", session) == (4, [], [])
