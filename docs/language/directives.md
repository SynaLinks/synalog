# Directives

Directives control predicate behavior. They **must be placed before** the rule definition they apply to.

```synalog
@OrderBy(TopCustomers, "total", "DESC");
@Limit(TopCustomers, 10);
TopCustomers(customer_id:, total? += amount) distinct :- Orders(customer_id:, amount:);
```

| Directive | Purpose |
|-----------|---------|
| `@OrderBy(Pred, "col1", ...)` | Sort order. Append `"DESC"` for descending. |
| `@Limit(Pred, n)` | Maximum number of rows. |
| `@Key(Pred, "col1", ...)` | Columns no two rows share the values of. |
| `@Recursive(Pred, n)` | Allow recursion with an iteration limit. See [Recursion](recursion.md). |
| `@ConstrainedSearch(Pred, models_limit: n)` | Allow a constrained search, of at most `n` models. See [Constrained search](constrained-search.md#limits). |
| `@Ground(Pred)` | Force materialization before dependents (performance). |
| `@Assert(Pred, name: "statement")` | State a property the predicate must satisfy. See [Assertions](../assertions.md). |

## `@OrderBy`

```synalog
@OrderBy(Stats, "category");
@OrderBy(TopCustomers, "total", "DESC");
```

Each item is a column of the predicate, optionally followed by `ASC` or `DESC` and by `NULLS FIRST` or `NULLS LAST` (in any case): `"total DESC"`, `"name"`, `"score desc nulls last"`. Nulls come last in both directions unless `NULLS FIRST` says otherwise, text is ordered by code point (`"B"` before `"a"`, `"Z"` before `"a"`) and booleans false before true, on every engine. Rows equal on every item come in any order: end the list with a column that tells them apart (`"total DESC", "customer_id"`) for pages to be stable. Anything else, such as an expression (`"x * 2"`), is refused by both the verifier and the compiler, since the item is written into the SQL's `ORDER BY`. To order by a computed value, compute it in a column of the rule.

The order is that of the predicate's own rows, as compiled or paged. A rule that reads the predicate reads its rows in no order, as SQL reads a subquery's, so its query is not sorted there; under an `@Limit`, the order chooses the rows kept, and they are sorted to choose them.

!!! warning "`@OrderBy` is mandatory in practice"
    Put `@OrderBy` on **every concept and rule**. Without a stable sort order, pagination (`limit`/`offset` in [`compile()`](../python-api.md#compile)) returns rows in a non-deterministic order between calls.

## `@Limit`

```synalog
@Limit(TopCustomers, 10);
```

The limit is a whole number of rows, 0 or more (0 gives no row). It is part of what the predicate holds: a rule that uses `TopCustomers` sees only its 10 rows, and so do its [assertions](../assertions.md).

`@Limit` combines with the `limit` argument of `compile()`: the effective limit is `min(limit, @Limit)`.

## `@Key`

```synalog
@Key(Payments, "psp_reference");
@Key(OrderLines, "order_id", "line");
Payments(psp_reference:, amount:) :- payments(psp_reference:, amount:);
```

A key is columns no two rows of the predicate share the values of, a NULL counting as equal to a NULL: a column that may be NULL is a key only if at most one row has it NULL. A predicate may have several keys, each one column or several together. Synalog does not check a key against the data, it trusts it: a key the data breaks makes a `distinct` rule built on it return duplicates.

A `distinct` rule whose rows keep a key removes no duplicates (its SQL has no `GROUP BY`), so the database can give a page's first rows without reading them all. A rule keeps a key when it reads one keyed predicate, its other conditions only compare or compute (no join, no `in` over a list), and its head has every column of the key, unchanged, under any name:

```synalog
Payment(ref: psp_reference, amount:) distinct :- Payments(psp_reference:, amount:), amount > 0;
```

`Payment` then has the key `ref`, and a rule reading it keeps it the same way. [`synalog_verified::keys`](../verification.md) proves that such a rule's rows keep the key, and that rows with a key have no duplicates to remove.

## `@Recursive`

Enables recursion on a predicate, with a maximum number of iterations:

```synalog
@Recursive(AllManagers, 20);
```

It takes the predicate and the number of iterations, nothing else. The number of iterations is optional (8 by default), a whole number, 1 or more. It bounds the recursion; Synalog stops earlier when the recursion converges. See [how recursion runs](recursion.md#how-recursion-runs).

## `@Ground`

Forces a predicate to be materialized before its dependents are evaluated, useful when a predicate is reused by many rules and recomputing it inline would be wasteful:

```synalog
@Ground(CustomerRevenue);
```

The table is named after the predicate, in Synalog's schema, `synalog_home` on every engine (`synalog_home.CustomerRevenue`; on Trino and Presto in a catalog of the same name, `synalog_home.synalog_home.CustomerRevenue`, so the customer's catalog can be read-only to Synalog's user). A predicate named after an SQL keyword gets `_table` added (`Order_table`), since `Order` does not parse as a table name.

As in Logica, the table is built in place under that name, dropped and created again by every run that needs it, from the data as it is then, and it stays after the run: it holds the predicate's rows of the last run, which other programs and tools can read. Runs at once that ground the same predicate build the same table, so one can read rows the other built, or fail. On PostgreSQL the table is dropped alone, never `CASCADE`: a view of yours built on it fails the drop and is not dropped with it. On ClickHouse it is a `MergeTree`, which a restart keeps; on SQLite, whose `synalog_home` is an in-memory database, it lasts as long as the connection. The tables synalog grounds itself (a recursion's steps, a predicate read twice) are a [plan](../python-api.md#plan)'s own (temporary tables on PostgreSQL, a name ending with a tag unique to the run elsewhere), dropped when it ends.

## `@Engine` (deprecated)

A program names no engine: the call that compiles or runs it does, with the `engine` keyword of the [Python API](../python-api.md) or `--engine` on the [command line](../cli.md), so the same program runs on every [engine](../engines.md). `@Engine(name)` is still read, as the engine of a call given none, and `check` warns of it. It will be removed in the next major release.

## `@Assert`

States a property of a predicate in first-order logic. Each property has a name, given as a named argument:

```synalog
@Assert(Ancestor, transitive: "∀ x y z, Ancestor x y → Ancestor y z → Ancestor x z");

@Recursive(Ancestor, 20);
Ancestor(x:, y:) :- Parent(x:, y:);
Ancestor(x:, y: z) :- Ancestor(x:, y:), Parent(x: y, y: z);
```

Unlike the other directives, it does not change the generated SQL, and it can be written before its predicate exists. Assertions are checked against a database with [`verify`](../cli.md). See [Assertions](../assertions.md).

## Complete example

`@OrderBy` and `@Limit` combined: the top 3 customers by total spend:

```synalog
--8<-- "docs/examples/directives.l"
```

??? example "Generated SQL and execution results"

    ```text
    --8<-- "docs/examples/directives.log"
    ```
