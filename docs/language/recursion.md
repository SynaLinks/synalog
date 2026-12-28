# Recursion

Recursive predicates compute **transitive closures**, relationships that span an arbitrary number of hops. This is the kind of query that is impossible to write correctly in plain SQL without engine-specific recursive CTEs.

Typical uses: org charts, referral chains, product taxonomies, bill of materials, dependency graphs.

## Transitive closure

Define a **base case** and a **recursive case**, and put the [`@Recursive` directive](directives.md#recursive) before the rules with an iteration limit:

```synalog
@Recursive(AllManagers, 20);

# Base case: direct manager
AllManagers(employee_id:, manager_id:) :- Employees(employee_id:, manager_id:);

# Recursive case: manager's managers
AllManagers(employee_id:, manager_id:) :-
  AllManagers(employee_id:, manager_id: intermediate),
  Employees(employee_id: intermediate, manager_id:);
```

## Shortest paths

Find shortest paths in weighted graphs by enumerating route costs recursively, then keeping the minimum per destination with a `Min=` aggregation:

```synalog
# Enumerate route costs from the origin, hop by hop.
@Recursive(RouteCost, 10);
RouteCost(destination:, cost:) :-
  ShippingRoutes(origin: "warehouse_main", destination:, cost:);
RouteCost(destination:, cost: total) :-
  RouteCost(destination: hub, cost: hub_cost),
  ShippingRoutes(origin: hub, destination:, cost:),
  total == hub_cost + cost;

# Keep the cheapest cost per destination.
@OrderBy(ShippingCost, "destination");
ShippingCost(destination:, total? Min= cost) distinct :- RouteCost(destination:, cost:);
```

The `@Recursive` iteration limit bounds the path length, so cyclic route graphs terminate; the final aggregation keeps only the cheapest route per destination.

## Cycle detection

The recursive closure of a parent/child edge detects cycles in a hierarchy: a node that is its own ancestor:

```synalog
@Recursive(AncestorOf, 100);
AncestorOf(ancestor_id:, descendant_id:) :- ParentOf(parent_id: ancestor_id, child_id: descendant_id);
AncestorOf(ancestor_id:, descendant_id:) :-
  AncestorOf(ancestor_id:, descendant_id: intermediate),
  ParentOf(parent_id: intermediate, child_id: descendant_id);

HierarchyCycle(node_id:) :- AncestorOf(ancestor_id: node_id, descendant_id: node_id);
```

## How recursion runs

A step applies every rule of the recursion once, also when predicates recurse through each other: `@Recursive(Even, 5)` over `Even` and `Odd` gives what five rounds of their rules give, whatever the engine and the depth.

On DuckDB, SQLite, PostgreSQL and MySQL, a recursion of one `distinct` predicate, without aggregation, whose rules are its first rows and steps that each read it once (the transitive closures above), is one recursive query (`WITH RECURSIVE`), whatever its depth: each row is numbered with the step that found it, a step reads the rows numbered below the depth, and the query ends when a step finds no new row. It writes no table, so it runs where the user may only read; with `@Recursive(P, -1)` it numbers nothing and runs until nothing changes. PostgreSQL takes one recursive rule per query, so there a recursion with two recursive rules is written as below.

Other recursions, and every recursion on BigQuery, are unrolled into a single query up to 20 steps; past 20 steps, or with `@Recursive(P, -1)`, they are computed into tables, step by step. On Presto, Databricks and Trino every recursion is computed into tables (their recursive queries take `UNION ALL` only, whose rows multiply with the paths to them): the planners of Presto and Spark take time exponential in the number of unrolled steps (20 steps took minutes to plan on Presto, 12 on Spark), and Trino copies an unrolled recursion into every query that reads it, past its limit of stages when a query reads it several times. A table per step costs one short query each.

- **Until it converges.** When Synalog runs a predicate (`synalog ... run`, [`synalog.execute`](../python-api.md#execute)), it stops a recursion as soon as a step changes nothing. A recursion that is not `distinct` holds a multiset: a step that finds a row again changes how many times it occurs, so the recursion has converged only when every row occurs as many times as after the step before. A recursion costs the steps its data needs: `@Recursive(AncestorOf, 100)` over a hierarchy 6 levels deep takes 6 steps, and `@Recursive(P, -1)` recurses until nothing changes, on every engine. Synalog refuses `@Recursive(P, -1)` for a recursion that may never converge ([Safety](#safety)).
- **One step, the new rows.** A recursion of one `distinct` predicate, without aggregation, whose rules reference it at most once (the transitive closures above) is evaluated semi-naively: each step derives rows only from the rows the previous step added, so a step costs what changed, not the whole relation. Other recursions (an aggregate such as `Min=` in the recursion, mutual recursion, a rule joining the recursion with itself) recompute the relation at every step.
- **No tables left behind.** The tables a run computes in Synalog's own schema (`synalog_home`) are dropped once its rows are read. They are the run's own: temporary tables on PostgreSQL, an in-memory database of the session's on DuckDB and SQLite, and on Trino, Presto, Databricks and BigQuery tables whose names end with a tag unique to the run, so runs at once never share them.
- **A script.** [`synalog.compile`](../python-api.md#compile) returns one SQL script. A recursive query stops by itself; a recursion computed into tables cannot, so the script writes every step out, up to the declared depth, and refuses one too deep to write out. Run those with Synalog.

## Safety

The [verifier](../verification.md) checks recursive programs at compile time: missing base cases, trivial loops, and unbounded recursion without `@Recursive` are all reported as errors before any SQL is generated.

`@Recursive(P, -1)` has no depth to stop it, so it is accepted only for a recursion sure to end, by the verifier and the compiler. The recursion is `distinct`, and each of its steps gives a column:

- a value copied from the recursion, or that comes from other predicates (a transitive closure);
- a counter with a bound: `n + 1` where the rule tests `n < 100`. When every step moves the same counter and reads one row of the recursion, its other columns can be anything;
- `Min= d + 1` or `Max= d - 1` (any number written out, or none), where `d` is read for nothing else: the fewest steps to a node.

Anything else needs a depth, also when its data would make it end: `Min= d + weight` (a cycle of negative weights never ends), a path written as text, `x * 2`.

```python
errors, warnings = synalog.check('''
@Recursive(N, -1);
N(x: 1) distinct;
N(x: y + 1) distinct :- N(x: y);
''')
# errors: ["[ Error ] Verification: '@Recursive(N, -1)' may never end: each step can compute a new value of 'x', in: ..."]
```

## Complete example

A management chain (transitive closure) and a shortest-path computation. The shortest path is written as a recursive `RouteCost` enumeration followed by a `Min=` aggregation per destination:

```synalog
--8<-- "docs/examples/recursion.l"
```

??? example "Generated SQL and execution results"

    ```text
    --8<-- "docs/examples/recursion.log"
    ```
