# Test: People dee cannot reach by follows. (from tests/programs/negation3/unreachable_from_dee.l)
# Expected Message (bigquery, trino, presto, databricks, clickhouse): This recursion takes more steps than a SQL script can hold

U(u: "ann", age: 31);
U(u: "bob", age: 25);
U(u: "cid", age: 40);
U(u: "dee", age: 19);
U(u: "eve", age: 52);
U(u: "fay", age: 28);
U(u: "gus", age: 35);
F(a: "ann", b: "bob");
F(a: "bob", b: "ann");
F(a: "bob", b: "cid");
F(a: "cid", b: "dee");
F(a: "dee", b: "cid");
F(a: "eve", b: "ann");
F(a: "fay", b: "fay");
F(a: "ann", b: "cid");
@Recursive(R, 5000);
R(v: b) distinct :- F(a: "dee", b:);
R(v: c) distinct :- R(v: b), F(a: b, b: c);
@OrderBy(Q, "v");
Q(v:) :- U(u: v), ~R(v:);
