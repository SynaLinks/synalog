# CLI interface

Installing the package also installs a `synalog` command (also available as `python -m synalog`). Run `synalog --help` for the full usage.

If you use [uv](https://docs.astral.sh/uv/), `uvx` runs the CLI in an ephemeral environment without installing anything:

```bash
uvx synalog program.l run Total      # on duckdb, the default engine
```

`uvx synalog` runs programs on duckdb (the default engine), sqlite (Python's built-in driver) and PostgreSQL: synalog depends on duckdb and on psycopg with its bundled libpq, so nothing else is needed on macOS or Linux.

## One-shot commands

The program file comes first, then the command.

```bash
synalog program.l run Predicate ...        # execute and print a table
synalog program.l run Predicate --csv      # execute and print CSV
synalog program.l verify [Predicate ...]   # check the @Assert statements
```

`run` and `verify` validate the whole program first and exit 1 with the verifier's errors if it is invalid, so there is no separate `check` step to forget. Verifier warnings, such as a rule whose conditions contradict each other, are printed to stderr and do not stop the command. `run` also checks the program's assertions against the database and exits 1, printing a few counterexamples, if one is violated. It accepts several predicate names and runs them in order. In a terminal, it renders the table with rich formatting; piped output falls back to plain text. Add `--csv` to `run` for machine-readable CSV instead of the rendered table.

`verify` runs every [assertion](assertions.md) of the program, or only those of the given predicates, against the database. It prints the counterexamples of each assertion that does not hold (5 by default, `--limit` to change) and exits 1 if any assertion is violated. Assertions that are pending or cannot be checked are listed and skipped.

`verify` also compares the [declared types](language/index.md#tables) of the tables with the database's: of every table, or of those the given predicates read. A declared type that does not hold every value of the column is an error, as is a `Required` column that has nulls (`verify` looks for one where the database allows them). What cannot be compared is said, and is no error: a type Synalog has none for, a `Decimal` on SQLite, which has no exact decimals, or a catalog the user may not read.

```console
$ synalog sales.l verify
✗ Orders.amount is declared Int, and the database has numeric(12,2): declare it Decimal(12, 2), or change the column
✓ 3 declared types match the database
```

```console
$ synalog family.l verify
✓ Ancestor.transitive holds
✗ Near.transitive is violated: ∀ x y z, Near x y → Near y z → Near x z
  2 counterexamples:
+---+---+---+
| x | y | z |
+---+---+---+
| a | b | d |
| a | c | d |
+---+---+---+
```

```console
$ synalog program.l run EngineeringTeam
+---------+--------+
| name    | salary |
+---------+--------+
| Alice   | 75000  |
| Charlie | 80000  |
+---------+--------+
2 rows
```

### Options

| Option | Meaning |
| --- | --- |
| `-c PROGRAM` | Pass the program text inline instead of `FILE`, like `python -c`. |
| `--engine <name>` | Target SQL dialect. Resolution order: this flag, then the project's engine, then `duckdb`. |
| `--limit N` / `--offset N` | Paginate the result. |
| `--csv` | With `run`: print results as CSV instead of a rendered table. |
| `--search REGEX` | With `run`: keep only rows where some column matches the regular expression `REGEX` (engine-native regex, not a SQL `LIKE` pattern). Applies to the filtered rows before pagination. |
| `--import-root DIR` | Directory where `import` statements look up `.l` files (repeatable). |
| `--load TABLE=PATH` | Load a csv/tsv/json/jsonl/parquet file as a table before running (repeatable), outside a project. In a project, use [`synalog load`](#load). |

Passing `-` as the file reads the program from stdin, and `-c` takes the program text directly, and both compose with the other options:

```bash
echo 'Greeting(text: "hi");' | synalog - run Greeting
synalog -c 'Greeting(text: "hi");' run Greeting
synalog -c 'Digit(d:) :- d in [1, 2, 3];' run Digit --limit 2 --offset 1
```

With `-c` there is no `FILE` argument: the positionals are the command and its predicates.

### Executing locally

`run` (optionally with `--csv`) executes the compiled SQL in-process:

- **duckdb**: the default engine, bundled with synalog; nothing extra to install.
- **sqlite**: Python's stdlib driver; Logica's runtime UDFs (ArgMin/ArgMax, ARRAY_CONCAT, ...) are registered when the `logica` package is installed.
- **psql**: bundled with synalog (psycopg with its own libpq); runs in a [project](#projects-synalogtoml) connected to PostgreSQL.

The [`Today` and `Now`](language/temporal.md) built-in concepts need no runner support, since the compiler inlines them per dialect, so they work on every engine.

A project's data files are loaded once, into a database of its own, with [`synalog load`](#load). A program outside a project runs in memory: `--load TABLE=PATH` loads a file before it runs, each time, and the program refers to it by the table name. Both work on duckdb and sqlite.

```console
$ synalog totals.l run Total --load sales=sales.csv
+--------+-------+
| region | total |
+--------+-------+
| north  | 15    |
| south  | 20    |
+--------+-------+
2 rows
```

duckdb and the PostgreSQL driver ship with synalog. For the other engines (`bigquery`, `trino`, `presto`, `databricks`, `clickhouse`, `mysql`), install their driver (`pip install 'synalog[trino]'`, ...) or compile in Python with [`synalog.compile`](python-api.md) and run the SQL with your own client.

### Imports

In a project, `import <folder>.<name>.<Name>;` statements resolve from the project's folder (the one holding `synalog.toml`), whichever file runs and wherever from: `import tables.orders.Orders;` reads the project's `tables/orders.l`. The program file's directory and the current directory come next. Pass `--import-root DIR` (repeatable) to search elsewhere; explicit roots replace the defaults.

In the [`shop` project](language/index.md), `rules/top_customers.l` builds on `rules/customer_revenue.l`:

```synalog
--8<-- "docs/examples/shop/rules/top_customers.l"
```

```console
$ synalog load data/orders.csv
$ synalog rules/top_customers.l run TopCustomers
+-------------+-------+
| customer_id | total |
+-------------+-------+
| 100         | 1450  |
| 300         | 430   |
+-------------+-------+
2 rows
```

`import rules.customer_revenue.CustomerRevenue as Revenue;` imports the same predicate under another name. Directives attached to an imported predicate (its `@OrderBy` here) travel with it.

### Errors

Errors go to stderr (shown in red in a terminal) and exit with code 1; usage mistakes (unknown option, missing argument) exit with code 2. Every error in a program starts with the same tag, then its kind: `[ Error ] Syntax:`, `[ Error ] Verification:` or `[ Error ] Compile:`. The three kinds are surfaced in the order the program is processed:

**Syntax errors** come from the parser. Both commands report them the same way, quoting the offending statement with a marker at the position where parsing stopped:

```console
$ synalog -c 'Bad(x) :- x ==;' run Bad
[ Error ] Syntax: Could not parse expression of a value.
Bad(x) :- x ==<EMPTY>
              ^^^^^^^
$ echo $?
1
```

**Verification errors** come from the formal [verifier](verification.md), which `run` and `verify` run over the whole program before compiling, reporting *all* problems at once, one per line:

```console
$ synalog -c 'A(x:, y:) :- B(x:);
C(z:) :- D(w:);' run A
[ Error ] Verification: Unbound variable 'y' in head of rule: A(x:, y:) :- B(x:); give it a value in the body: read a column into it ('B(y:)', or 'B(column: y)'), or compute it ('y == ...').
[ Error ] Verification: Unbound variable 'z' in head of rule: C(z:) :- D(w:); give it a value in the body: read a column into it ('D(z:)', or 'D(column: z)'), or compute it ('z == ...').
[ Error ] Verification: Undefined predicate 'B': not defined and not a built-in; did you mean 'A'?
[ Error ] Verification: Undefined predicate 'D': not defined and not a built-in; did you mean 'A'?
```

**Compile errors** come from `run` when SQL generation fails, for example when the requested predicate does not exist:

```console
$ synalog -c 'Greeting(text: "hi");' run Missing
[ Error ] Compile: No rules are defining 'Missing', but compilation was requested.
```

A failing program never produces partial output: `run` either prints the table or the error.

## Projects: `synalog.toml`

A Synalog program is a [project](language/index.md): a folder with a `synalog.toml`, its predicates in `tables/`, `entities/`, `relationships/`, `rules/` and `utils/`, one per file. The file names and describes the project, and its `[connection]` says which database it runs on, as plain fields — commit it:

```toml
[project]
name = "sales"
description = "Orders and customers: revenue, active customers, countries."

[connection]
engine = "psql"
host = "db.example.com"
port = 5432
database = "sales"
user = "analyst"
schema = "public"
```

Secrets never go in the file (synalog refuses it): each comes from the environment as `SYNALOG_<ENGINE>_<FIELD>` — `SYNALOG_PSQL_PASSWORD`, `SYNALOG_DATABRICKS_ACCESS_TOKEN`, or `GOOGLE_APPLICATION_CREDENTIALS` for BigQuery — usually from the project's `.env`, kept out of git. Anywhere in the project, `run`, `verify` and `discover` use that engine and connection, and [imports](#imports) resolve from the project's folder. The project's file is the only place a connection comes from: `--engine` chooses the dialect, and a remote engine runs only through the project's connection to it. The fields of every engine are in `synalog.project.ENGINES`.

### Init

```console
$ synalog init
Initialized /path/to/sales (data, tables, entities, relationships, rules, utils + synalog.toml, .env.template, .gitignore, AGENTS.md, CLAUDE.md)
```

`synalog init [PATH]` scaffolds a layer project — here, or at the given path:

```
sales/
├── data/
├── tables/
├── entities/
├── relationships/
├── rules/
├── utils/
├── synalog.toml
├── .env.template
├── .gitignore
├── AGENTS.md
└── CLAUDE.md -> AGENTS.md
```

Each folder gets a `.gitkeep`; `synalog.toml` names the project after its folder and documents every engine's connection, commented out (without one the project runs in memory on DuckDB, the default, with no tables); `.env.template` lists the engines' secrets, to copy to `.env` and fill in; `.gitignore` keeps `.env` out of git. `AGENTS.md` explains the layer — layout, conventions, commands — to any coding agent; `CLAUDE.md` links to it. An existing `synalog.toml` is kept and refuses the command: nothing is overwritten.

### Connect

```console
$ synalog connect psql host=db.example.com database=sales user=analyst password=...
Connected /path/to/sales/synalog.toml to psql (secrets in .env, connection tested)
$ synalog connect
/path/to/sales/synalog.toml
  engine = psql
  host = db.example.com
  ...
  password: SYNALOG_PSQL_PASSWORD set
$ synalog connect test
Connection to psql (db.example.com) works
```

`synalog connect <engine> key=value ...` writes it — the non-secret fields to `synalog.toml`, the secret ones to `.env` — `synalog connect` shows it (secrets hidden), `synalog connect clear` removes it, with its secrets: the other lines of `.env` are kept. It runs in the project's folder — the nearest `synalog.toml`'s, else the current directory — keeps the file's other tables, adds `.env` to `.gitignore`, and writes nothing when a required field is missing. The connection is tested before it is written (a database that does not answer writes nothing), and `synalog connect test` re-tests it any time.

### Load

`synalog load` makes data files tables of the project's own database, when it has no server:

```console
$ synalog load data/orders.csv data/customers.parquet
Loaded orders (120 rows)
Loaded customers (30 rows)
into /path/to/sales/data.duckdb
Wrote tables/orders.l
Wrote tables/customers.l
```

It reads csv, tsv, json, jsonl, ndjson and parquet, and `data/*.csv` loads them all. The database is a file at the project's root, `data.duckdb`, or `data.sqlite` with `--engine sqlite`. The first load creates it, connects the project to it in `synalog.toml` and keeps it out of git. From then on `run`, `verify` and the Python API read it like any other database, and never write to it.

- **Names.** A table has the name of its file. One that cannot name a table (`Orders 2024.csv`, `order.csv`), or that two files share, is an error: name the table yourself, `synalog load orders_2024='data/Orders 2024.csv'`.
- **Values.** A column has one type, that of all its values, the same on both engines: `01234` stays a text, and a number in a column of texts too. SQLite holds a date or a time as its text, and refuses what it cannot hold, a NaN or an integer past 64 bits.
- **A csv** names its columns on its first line, and has as many cells on every other: a line with more, or fewer, is an error.
- **Loading again** replaces the table of that file. A command that reads the database warns when a file was modified since it was loaded. It does not load it by itself.
- **All or none.** When one file cannot be loaded, the database stays as it was.
- **`tables/`.** Each new table gets its file there, with the [types](language/index.md#tables) of its columns. A file that exists is kept as it is: run `synalog discover` when the columns change.
- **After a clone**, the database is missing, since git does not have it: load the files again.

To use a DuckDB or SQLite database you already have, connect it: `synalog connect duckdb path=mine.duckdb`. The path is from the project's folder. Files can be loaded into it too, but never over a table that did not come from one.

### Discover

`synalog discover` reads the database's schema and writes the project's `tables/`: one file per table, named after its schema and its own name in snake_case (`tables/public_order_items.l`), mapping the table to a predicate ordered by its first column, with a description made from the table's name (`public.order_items` → "Order items.") until someone writes a better one.

```console
$ synalog discover
Wrote 2 table file(s) to /path/to/sales/tables
```

```synalog
---
name: PublicOrders
description: Orders.
---
@OrderBy(PublicOrders, "order_id");
PublicOrders(order_id:, customer_id:, amount:, status:) :- public.orders(order_id:, customer_id:, amount:, status:),
  order_id ~ Required(Int), customer_id ~ Int, amount ~ Decimal(12, 2), status ~ Str;
```

A table whose name is not all lowercase letters, digits and `_` is read in backticks, with its schema: `` `public.Order Items` ``. A predicate's name has only letters and digits, and begins with a letter: `2024_sales` is `Table2024Sales`, `now`, a name of Synalog's, is `NowTable`, and a number is added to the second of two tables of one name (`SkuCount2`). A table that no program can name (`a.b`) is listed.

Run it again when the schema changes: the declarations are regenerated, and a file's front matter (its description, keywords, ...) is kept as written. A table the database no longer has keeps its file, since entities and relationships may import it, and is listed. It needs a project connected to its database: PostgreSQL, Trino, Presto, Databricks, BigQuery, ClickHouse, MySQL, or a DuckDB or SQLite file.

The [types](language/index.md#tables) are those of the database's columns. A column is `Required` when the database refuses nulls in it. One whose type Synalog has none for (a JSON, an enumeration, an array of a fixed size, a MySQL `tinyint(1)`) is left without; a record is given the fields that have one (`{city: Str, ...}`).

SQLite types values, not columns: there, a column's type is that of its values.
