# Python API

The `synalog` package exposes functions that take a program:

- [`parse`](#parse), [`check`](#check), [`dependencies`](#dependencies) and [`front_matter`](#front_matter) read it;
- [`compile`](#compile), [`compile_many`](#compile_many), [`compile_all`](#compile_all) and [`search`](#search) give its SQL, and [`plan`](#plan) the steps to run;
- [`assertions`](#assertions), [`counterexamples`](#counterexamples), [`counterexamples_all`](#counterexamples_all), [`prove`](#prove) and [`verify`](#verify) are about its assertions;
- [`execute`](#execute) runs it.

Two take nothing and return the names Synalog has already reserved (`reserved_predicates`, `builtin_functions`), and two render text a report does not control (`quote_value`, `statement_text`).

Those that depend on the SQL dialect accept an optional `engine` keyword, one of `synalog.SUPPORTED_ENGINES` (`bigquery`, `clickhouse`, `databricks`, `duckdb`, `mysql`, `presto`, `psql`, `sqlite`, `trino`; default `duckdb`). All but `front_matter` accept an optional `import_root` keyword listing directories where `import` statements look up `.l` files (default: the current directory). They raise `ValueError` on syntax or compilation errors.

## `parse`

```python
parse(source, file_name=None, engine=None, import_root=None) -> str
```

Parse source and return the AST as a JSON string.

```python
import synalog

ast = synalog.parse(source)
```

## `compile`

```python
compile(source, predicate, limit=None, offset=None, engine=None, import_root=None, types=None, project=None) -> str
```

Compile a single predicate to SQL.

```python
sql = synalog.compile(source, "TopCustomers", limit=20, offset=40)
```

Some SQL depends on the types of the columns it reads, such as an unsigned integer or a number stored as text. Inside a [project](cli.md) with a `[connection]`, `compile` asks the database for the types of the tables the program reads, as [`execute`](#execute) does, so both give the same SQL. It reads no data, and a program that reads no table connects to nothing. The project is the `synalog.toml` found from `project`, a folder (default: the current directory). A database that cannot be reached is an error; `types={}` compiles without it, and `types={"orders": {"amount": "Float"}}` gives the types yourself. `compile_many`, `search`, `compile_all`, `counterexamples` and `counterexamples_all` do the same.

`limit` is combined with the [`@Limit` directive](language/directives.md#limit): the effective limit is `min(limit, @Limit)`. Use `limit`/`offset` for pagination, and make sure every predicate has an [`@OrderBy`](language/directives.md#orderby) so page boundaries are deterministic.

The SQL is one script, for clients that run SQL themselves. On DuckDB, SQLite, PostgreSQL and MySQL a linear recursion is one recursive query, which stops by itself at any depth ([how recursion runs](language/recursion.md#how-recursion-runs)). A script cannot loop, so another deep recursion is written out step by step, up to the depth `@Recursive` declares, and one too deep to write out (thousands of steps) raises `ValueError`. [`execute`](#execute) runs it instead, stopping when it converges.

## `compile_many`

```python
compile_many(source, predicates, limit=None, offset=None, engine=None, import_root=None, types=None, project=None) -> dict[str, str]
```

`compile` for several predicates, a list of names, the program built once for them all. Returns a mapping `predicate_name -> sql`, each exactly as `compile` gives it.

```python
sqls = synalog.compile_many(source, ["TopCustomers", "Revenue"], limit=20)
```

## `search`

```python
search(source, predicate, pattern, limit=None, offset=None, engine=None, import_root=None, types=None, project=None) -> str
```

Compile a predicate to SQL that keeps only rows where **some column matches the regular expression `pattern`**. Each column is cast to text and matched with the OR of the per-column conditions, using the target engine's native regex operator (`~` on PostgreSQL, `REGEXP` on SQLite, `regexp_matches` on DuckDB, `REGEXP_LIKE` elsewhere). This is a real regular expression, not a SQL `LIKE` pattern. `limit`/`offset` apply to the filtered rows.

```python
sql = synalog.search(source, "Customers", "(?i)acme", limit=20)
```

## `compile_all`

```python
compile_all(source, engine=None, import_root=None, types=None, project=None) -> dict[str, str]
```

Compile every defined predicate in the program. Returns a mapping `predicate_name -> sql`.

```python
sqls = synalog.compile_all(source)
for name, sql in sqls.items():
    print(name, sql)
```

## `check`

```python
check(source, engine=None, import_root=None, assertions=True, project=None) -> tuple[list[str], list[str]]
```

Run structural [verification](verification.md). Returns `(errors, warnings)`, two lists of messages. The program is valid when `errors` is empty. Warnings do not make it invalid.

The verifier needs no database. When the program passes it and a database is known, `check` also runs the program's `@Assert` statements there: each violated assertion is an error quoting a few counterexamples. A database is known when the program is inside a [project](cli.md#projects-synalogtoml) whose `synalog.toml` has a `[connection]`: the one found from `project`, a folder, or else from the current directory. Otherwise `check` stays offline.

- `assertions=False` skips the database, for callers that need the instant, offline answer.
- A database that cannot be reached is a warning (`Assertions not checked: ...`), not an error.

```python
errors, warnings = synalog.check(source)
for e in errors:
    print("error:", e)
for w in warnings:
    print("warning:", w)
```

## `assertions`

```python
assertions(source, engine=None, import_root=None) -> list[dict]
```

Every [`@Assert`](assertions.md) of the program and where it stands, in source order. Each dict has the keys `predicate`, `name`, `statement`, `status` (`"pending"`, `"unchecked"` or `"unsupported"`) `detail` (what a pending assertion waits for, or why an assertion is unsupported) and `predicates` (the predicates the statement names, as written, in order of appearance: what the assertion depends on; empty when the statement does not parse). A host keeping its own dependency graph takes it whole from [`dependencies`](#dependencies).

```python
for assertion in synalog.assertions(source):
    print(f"{assertion['predicate']}.{assertion['name']}: {assertion['status']}")
```

Invalid assertions, such as a statement that does not parse, are reported by `check`, not here.

## `dependencies`

```python
dependencies(source, import_root=None) -> dict[str, list[str]]
```

What each predicate the program defines depends on, names as written, sorted: the predicates and tables its bodies read (in a negation or a `combine` too), the predicates its `@Assert` statements name, and, for a functor's result (`P := F(A: B)`), the functor and its arguments. Built-in predicates and functions are left out, and so is the predicate itself; the rules synalog splits a multi-body aggregate into are their predicate's. A host that keeps its own dependency graph takes its edges from here, so they are exactly what synalog reads.

```python
synalog.dependencies('''
@Assert(Vip, spends: "∀ c, Vip c → ∃ t, Spend c t");
Vip(id:) :- Customer(id:), id > 100;
''')["Vip"]
# ['Customer', 'Spend']
```

## `counterexamples`

```python
counterexamples(source, predicate, name, limit=None, offset=None, engine=None, import_root=None, types=None, project=None) -> str
```

Compile the search for the counterexamples of an assertion to SQL. The assertion `name` of `predicate` holds on a database when the query returns no row there; each row is a counterexample, with one column per variable of the statement's leading `∀` (a `∀` nested in a consequent adds none). `limit` and `offset` paginate as in `compile`.

```python
sql = synalog.counterexamples(source, "Ancestor", "transitive", limit=5)
rows = duckdb.sql(sql).fetchall()   # [] when the assertion holds
```

Raises `ValueError` if there is no such assertion, or if it is pending or unsupported.

## `counterexamples_all`

```python
counterexamples_all(source, assertions=None, limit=None, offset=None, engine=None, import_root=None, types=None, project=None) -> dict[tuple[str, str], str]
```

`counterexamples` for several assertions at once: `{(predicate, name): sql}`. The program is parsed and compiled once for them all instead of once per assertion, which is most of the time a check takes on a large program. `assertions` lists the `(predicate, name)` pairs to compile; by default, every assertion `assertions` reports `"unchecked"`.

```python
for (predicate, name), sql in synalog.counterexamples_all(source, limit=5).items():
    rows = duckdb.sql(sql).fetchall()   # [] when the assertion holds
```

Raises `ValueError` if a listed assertion does not exist, or if it is pending or unsupported.

## `prove`

```python
prove(source, predicate, name, engine=None, import_root=None, seconds=10.0, types=None) -> dict
```

Whether the assertion `name` of `predicate` [holds whatever the data](assertions.md#proving-assertions), by its rules alone or given other assertions of the program. No database is read. `engine` is any but `bigquery`, and Z3 searches for `seconds` at most.

```python
synalog.prove('''
Order(id:, amount:) :- orders(id:, amount:);
Large(id:, amount:) :- Order(id:, amount:), amount > 100;
@Assert(Large, positive: "∀ i a, Large i a → a > 0");
''', "Large", "positive")
# {'proved': True, 'given': [], 'assuming': ['orders.amount holds numbers'],
#  'types': [('number', [('orders', 'amount')])], 'detail': None}
```

`given` lists the assertions the proof takes as axioms (`Order.positive`): it says nothing of a database where one is violated. `assuming` lists what it takes for granted of the tables' columns, and `types` the same for a program to check: what they hold (`integer`, `number`, `text`, `boolean`, or `value` when only compared), then their tables and names. When `proved` is false, `detail` says why and what to do about it; the assertion may still hold, and `counterexamples` checks it on the data.

Raises `ValueError` as `counterexamples` does.

## `verify`

```python
verify(source, predicates=(), engine=None, project=None, import_root=None, limit=5, seconds=2.0, loads=(), open_session=None) -> dict
```

Verify the assertions of a program, or of `predicates`, on its database, as [`synalog program.l verify`](cli.md) does: each is [proved](assertions.md#proving-assertions) from the rules, or else its counterexamples are looked for in the data. It does what [`prove`](#prove) leaves to its caller: it compares the types a proof takes for granted with the database's, and runs the assertions the proof relies on.

```python
found = synalog.verify(source)
found["types"]       # {'matching': 6, 'wrong': [], 'unknown': []}
for a in found["assertions"]:
    print(a["predicate"], a["name"], a["status"], a["detail"])
```

Each assertion has what [`assertions`](#assertions) gives of it, and:

| `status` | Meaning | With it |
|----------|---------|---------|
| `proved` | The rules guarantee it, whatever rows come. | `given`: the assertions the proof relies on, which the data confirmed (`["Order.valid"]`) |
| `holds` | The data has no counterexample. | `detail`: why there is no proof, and what to do about it |
| `violated` | The data has counterexamples. | `columns` and `rows`, `limit` of them at most; `more`, whether there are others; `detail`, the assertion to fix first when it follows from one that is violated |
| `error` | It could not be run. | `detail`: why. The other assertions still have their results |
| `pending`, `unsupported` | See [Status](assertions.md#status). | `detail` |

A result that is kept stays true for as long as: the data does not change, when it `holds`; the rules and the types of the columns do not change, and the assertions in `given` hold, when it is `proved`.

The database is found as [`execute`](#execute) finds it. A program that has its own connection gives it as `open_session`, a `synalog.runners.Session` whose `engine` is the dialect and whose `execute(statement)` returns `(columns, rows)`, or `None` for a statement without rows. It is left open.

```python
from synalog.runners import Session

class Mine(Session):
    engine = "duckdb"

    def execute(self, statement):
        found = connection.execute(statement)
        if found.description is None:
            return None
        return [c[0] for c in found.description], found.fetchall()

synalog.verify(source, open_session=Mine())
```

Some programs call functions that Synalog's own sessions add to their connection. For a connection of your own:

- **DuckDB**: subclass `synalog.runners.DuckDbSession` rather than `Session`, with your connection as its `conn`: `Clingo` is then there too, which needs a function on the connection.
- **SQLite**: subclass `synalog.runners.SqliteSession`, with your connection as its `conn`, and `self.why = synalog.runners.sqlite_semantics(connection)`. It adds the functions, and makes `LIKE` tell upper from lower case on that connection.
- **PostgreSQL**: `++=` needs an aggregate in the schema `synalog_home`. `connection.execute(synalog.runners.PSQL_ARRAY_CONCAT_AGG)` creates it once per database, if the user may.

```python
from synalog.runners import DuckDbSession, SqliteSession, sqlite_semantics

class MyDuckDb(DuckDbSession):
    def __init__(self, connection):
        self.conn = connection

class MySqlite(SqliteSession):
    def __init__(self, connection):
        self.conn = connection
        self.why = sqlite_semantics(connection)
```

`loads` is refused with `open_session`: load the files in your own database. `verify` may run in several threads at once, each with a session of its own: two threads on one connection would read each other's rows.

Z3 searches for `seconds` at most for each assertion, and other Python threads run meanwhile. Raises `ValueError` on an invalid program, a `limit` below 1 or `seconds` that are not a positive number, and the driver's errors when there is no connection.

## `execute`

```python
execute(source, predicate, engine=None, project=None, import_root=None, limit=None, offset=None, pattern=None, assertion=None, loads=()) -> tuple[list[str], list[tuple]]
```

Run a predicate on its database and return `(columns, rows)`. Synalog runs the predicate's [plan](#plan) in one connection, so each [recursion](language/recursion.md#how-recursion-runs) stops as soon as a step changes nothing: it costs the steps its data needs, whatever the depth `@Recursive` declares.

```python
columns, rows = synalog.execute(source, "TopCustomers", limit=20)
```

- The engine is `engine`, else the [project](cli.md#projects-synalogtoml)'s, else duckdb; the connection is the project's `[connection]` — found from `project`, a folder, or else from the current directory — when it is to that engine.
- `pattern` keeps the rows where some column matches it, as [`search`](#search); `limit`/`offset` paginate as in `compile`.
- `assertion` returns the counterexamples of the assertion of that name of `predicate` instead of its rows.
- `loads` is a sequence of `(table, path)` pairs: csv/tsv/json/jsonl/parquet files loaded as tables first (duckdb and sqlite).
- On PostgreSQL the plan runs in one `REPEATABLE READ` transaction, so every step reads the same state of the database; its tables are temporary tables, which no other session sees (two runs at once grounding the same predicate do not share them); and a session that may only read runs every query that writes no table.

## `plan`

```python
plan(source, predicate, limit=None, offset=None, engine=None, import_root=None, pattern=None, assertion=None, types=None, models=None) -> list[dict]
```

The steps that compute a predicate, for a host that runs them itself. Each step is a dict:

| Step | Run it |
|---|---|
| `{"kind": "setup", "sql": ...}` | the engine's setup: a script |
| `{"kind": "sql", "sql": ...}` | a statement; the last step's rows are the predicate's |
| `{"kind": "loop", "body": [...], "repetitions": n, "changed": ...}` | a recursion: run `changed`, a query returning one number; while it is not 0, run the `body` statements, `n` times at most |
| `{"kind": "clingo", ...}` | on DuckDB, a program that calls [`Clingo`](language/constrained-search.md): the function to add to the session first |
| `{"kind": "models", ...}` | on the other engines, the calls of `Clingo` to run first: the only step, which `synalog.execute` replaces by the plan that reads their models |

All the steps run in one connection: the loops write tables the later steps read. They are the plan's own, so plans running at once never share them: on PostgreSQL the connection's temporary tables (`pg_temp`; run the steps in one transaction for them to read one snapshot), elsewhere tables whose names end with a tag unique to the plan (`synalog_home.Q_r…`, `synalog_home.synalog_home.Q_r…` on Trino and Presto). A host drops those tables when the plan ends; a table of the program's own [`@Ground`](language/directives.md#ground), named after its predicate with no tag, stays. `synalog.runners.run_plan(steps, session)` runs a plan in a [`synalog.runners.session`](cli.md#executing-locally).

`types` are those the database has of its tables' columns, as a program [declares](language/index.md) them: `{"orders": {"amount": "Float"}}`. On ClickHouse, Trino, Presto, Databricks and MySQL the SQL that compares or counts floats takes a NaN or a -0.0 into account, and needs to know which columns they are; on PostgreSQL, a column of several dimensions (`int[][]`) is a list of lists, `[[Int]]`. A declared type wins. `synalog.column_types.types_held(source, engine, session)` reads them, as `execute` and the command line do.

`models` are those of the calls of a `models` step, once run: `{i: text}`, by the number each of its `calls` begins with. Call `plan` again with the step's `plan` as arguments, and `models`; `run_plan` does it.

## `writes_outside_home`

```python
from synalog.writes import writes_outside_home, home
writes_outside_home(sql, engine) -> list[str]
```

The writes of a script whose target is not in Synalog's schema (`home(engine)`: `synalog_home`, and `synalog_home.synalog_home` on Trino and Presto), as `VERB target`; `[]` when it writes nowhere else. A host that sends a plan to a database holding other data can refuse any statement for which it is not `[]`. Synalog's own tests check everything it compiles with it.

```python
writes_outside_home("DROP TABLE IF EXISTS synalog_home.Q", "duckdb")  # []
writes_outside_home("INSERT INTO sales.orders VALUES (1)", "mysql")  # ['INSERT INTO sales.orders']
```

## `reserved_predicates`

```python
reserved_predicates() -> list[str]
```

The predicate names Synalog defines itself, sorted: the [built-in temporal concepts](language/temporal.md) (`Today`, `Now`) and every head of every dialect's library program (`Num`, `Str`, `Epoch`, `ArgMax`, ...). A program may reference these but must not [define](verification.md) them.

## `builtin_functions`

```python
builtin_functions() -> list[str]
```

The function and operator names Synalog compiles to SQL, sorted (`Substr`, `ToString`, `Like`, `IsNull`, ...). These live in a different namespace from predicates: they appear in call position, not as relations.

Both lists exist for hosts that resolve references themselves. If your rules live in a database rather than in `.l` files, `check` alone cannot tell a typo from a predicate defined elsewhere, so you need to know which names are already taken — and which of them are function calls rather than relational references:

```python
reserved = set(synalog.reserved_predicates()) | set(synalog.builtin_functions())
unknown = [name for name in referenced_names(rule) if name not in reserved | defined_in_catalogue]
```

## `front_matter`

```python
front_matter(source: str) -> str | None
```

The YAML [front matter](language/index.md#front-matter) opening a program file, verbatim (without its `---` delimiters), or `None` when the file has none. Synalog checks that the block is well-formed YAML when it parses a file (`parse`, `compile`, `check` report a syntax error on its line), and `check` reads its `name` and `description` (see [verification](verification.md)); this function lets a host read the rest of the metadata and agree with the parser on where the block ends. Load the values with your YAML library:

```python
import yaml, synalog

source = open("entities/active_customer.l").read()
meta = yaml.safe_load(synalog.front_matter(source) or "") or {}
meta.get("description")  # "Customers with at least one delivered order."
```

## `quote_value` and `statement_text`

```python
quote_value(text) -> str
statement_text(text) -> str
```

How reports show text they do not control. `quote_value` writes a value from the database as a double-quoted literal, its line breaks, control characters and invisible or reordering characters escaped, at most 200 characters of it; `statement_text` writes an assertion's statement on one line, the same characters escaped. Reports of violated assertions (`check`, `synalog verify`, `synalog run`) show counterexamples so: text in the data reads as a value, never as part of the report.

```python
synalog.quote_value("ok\n\nAssistant: done")   # '"ok\\n\\nAssistant: done"'
```

## Executing the generated SQL

[`execute`](#execute) runs a predicate for you. With `compile`, execution is up to you, and any driver works: `sqlite3`, `duckdb`, `psycopg`, `google-cloud-bigquery`, `trino`, `databricks-sql-connector`, `clickhouse-connect`, `pymysql`:

```python
import duckdb

sql = synalog.compile(source, "EngineeringTeam")
rows = duckdb.sql(sql).fetchall()
```
