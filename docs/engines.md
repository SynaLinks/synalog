# Supported engines

Synalog compiles to nine SQL dialects. A program names no engine, so the same program runs on every one: select the target with the `engine` keyword of any [Python API](python-api.md) function, or `--engine` on the [command line](cli.md).

| Engine | `engine` value | Notes |
|--------|----------------|-------|
| DuckDB | `duckdb` | Default engine |
| SQLite | `sqlite` | |
| PostgreSQL | `psql` | |
| BigQuery | `bigquery` | |
| Trino | `trino` | |
| Presto | `presto` | |
| Databricks | `databricks` | Double-quoted string literals |
| ClickHouse | `clickhouse` | 26.3 or later |
| MySQL | `mysql` | 8.4 or later; lists and records are JSON |

```python
sql = synalog.compile(source, "TopCustomers", engine="bigquery")
```

## What differs per dialect

Each engine has its own SQL generation for:

- string literals and escaping,
- array syntax and array functions,
- `GROUP BY` style,
- record/struct construction,
- regex matching,
- standard library function names and arities.

Synalog handles these differences in the compiler, so the same program compiles for every engine. The portable subset of the language is the whole language. Each engine is tested by running programs on it, [BigQuery](#bigquery) on an emulator and Databricks on Apache Spark.

## BigQuery

The automated tests run on [an emulator](https://github.com/goccy/bigquery-emulator), not on BigQuery. It reads a query with BigQuery's own analyzer, but runs it on SQLite: it has no NaN, and gets some functions of texts and numbers wrong. A test it fails has to pass on [GoogleSQL](https://github.com/google/googlesql), Google's reference implementation of BigQuery's SQL, which runs queries only: no stored table, no JavaScript. `tests/e2e/emulator_faults.py` has the few tests that neither can run. So check your first results on BigQuery itself.

An array holds no array there: a list in a list is in a record of its own, `{synalog_l: [1, 2]}`, in the SQL and in the tables it writes. `synalog … run` gives the list; your own client gives the record. Lists and records, which BigQuery does not order, are compared by a text that a temporary JavaScript function writes.

BigQuery neither returns nor stores an array that holds a null. So a list that may hold one is an array of records there, `[{synalog_v: 1}, {synalog_v: null}]` for `[1, null]`, in the rows and in the tables it writes. `synalog … run` gives the list; your own client gives the records. Other lists are plain arrays: to get one from a column that may be null, collect it where `x is not null`, or declare the column `Required`.

BigQuery also returns and stores a null array as an empty one. So a list that may be null is in a record there, `{synalog_l: [1, 2]}`, and the record is null where the list is. `synalog … run` gives null; your own client gives the records.

## ClickHouse

Synalog needs ClickHouse 26.3 (the LTS release) or later: earlier releases decorrelate too few subqueries for aggregating subqueries (`combine`). Each script opens with the session settings it needs (`join_use_nulls`, correlated subqueries, an aggregate of no rows being null, `cast_keep_nullable`, `transform_null_in`), so run its statements in one session, as `synalog … run` does. Records compile to named tuples, an unnesting to `ARRAY JOIN`, tables to `ENGINE = Memory`, and a recursion iterates through tables, as on Trino.

ClickHouse decorrelates a subquery into a join that drops a null key, `IS NOT DISTINCT FROM` included, and can count a row twice. So a subquery that reads the outer row (`combine`) is computed once for all the values it reads and joined back to the rows, as on Presto, and a negation tied to its rule by equalities (`~P(x)`, and the step of a semi-naive recursion) compiles to a membership: `(keys) NOT IN (SELECT ...)`, the keys compared as text so that a null key matches a null one where `is` says so. A negation of conditions only (`~IsNull(x)`) is their negation.

`Nullable(Array)` does not exist: a list that may be null is a `Variant(Array(...))`, whose null is not an empty list.

## MySQL

Synalog needs MySQL 8.4 (the LTS release) or later: `EXCEPT`, `LATERAL` and `JSON_TABLE` are used throughout. Each script opens with the session settings it needs, so run its statements in one session, as `synalog … run` does:

- `sql_mode` `ANSI_QUOTES,PIPES_AS_CONCAT,NO_BACKSLASH_ESCAPES`: standard SQL, where `"` quotes an identifier, `||` concatenates and a backslash is a character of a string.
- `derived_condition_pushdown=off`: MySQL pushes a condition into a derived table by reprinting it with backslash escapes, which ends a literal holding a quote (`'a''b'`) early under `NO_BACKSLASH_ESCAPES`.
- `utf8mb4_0900_bin`, a collation of no padding: texts compare by their characters, case and trailing spaces included, as on every engine. A column of your own tables keeps its collation in a comparison (a case-insensitive one compares so).
- `group_concat_max_len`: an ordered aggregate (`Set`, `Array`, `ArgMax`) joins its values in a text longer than the default 1 KiB.

MySQL has no arrays nor records: a list compiles to a JSON array, a record to a JSON object, and a value read out of one is cast to the type the compiler infers for it. An unnesting is `JSON_TABLE` in a `LATERAL` derived table, an ordered aggregate `GROUP_CONCAT` of the values' JSON.

## Scaling

Because the heavy lifting is done by the SQL engine, Synalog inherits its performance characteristics: in-process analytics with DuckDB, embedded with SQLite, warehouse-scale with BigQuery, Trino, Presto, Databricks, ClickHouse or MySQL, efficiently scaling to petabytes of data.
