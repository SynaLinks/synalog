<div align="center">
<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/SynaLinks/synalinks/main/img/synalinks-dark.svg">
  <img height="200" alt="Synalinks" src="https://raw.githubusercontent.com/SynaLinks/synalinks/main/img/synalinks-light.svg">
</picture>
</div>

<div align="center">

![Beta](https://img.shields.io/badge/Release-Beta-blue.svg)
[![PyPI](https://img.shields.io/pypi/v/synalog?logo=pypi&logoColor=white&cacheSeconds=86400)](https://pypi.org/project/synalog/)
[![Downloads](https://static.pepy.tech/badge/synalog)](https://pepy.tech/project/synalog)
[![Discord](https://img.shields.io/discord/1118241178723291219?logo=discord&logoColor=white&label=Discord&cacheSeconds=3600)](https://discord.gg/82nt97uXcM)
[![CI](https://github.com/synalinks/synalog/actions/workflows/CI.yml/badge.svg)](https://github.com/synalinks/synalog/actions/workflows/CI.yml)
[![Documentation](https://github.com/synalinks/synalog/actions/workflows/docs.yml/badge.svg)](https://github.com/synalinks/synalog/actions/workflows/docs.yml)
[![License: Apache-2.0](https://img.shields.io/badge/License-Apache_2.0-green.svg)](https://opensource.org/license/apache-2-0)

</div>

# Synalog
## Formally verified logic and arithmetic over your data, with no extra infrastructure

Synalog is a logic programming language that compiles to **SQL**. You, or an AI agent, write short rules that mix logic and arithmetic, and state what their results must satisfy. Synalog checks the program before any query runs, **proves** the statements it can, whatever the data, and searches your tables for counterexamples to the others. It is one Python package, and it runs on the database you already have.

- **[Formal verification](#formal-verification)**: state what must hold with [assertions](#assertions), and [Z3](#proofs-with-z3) proves it.
- **[Logic and arithmetic together](#logic-and-arithmetic-together)**: joins, negation and recursion in the same rule as sums, ratios and bounds, and a [solver](#constrained-search-with-clingo) for the best choice under constraints.
- **[No additional infrastructure](#no-additional-infrastructure)**: `pip install synalog`. No server, no graph database, no solver to set up, no data to move.

It belongs to the [Datalog](https://en.wikipedia.org/wiki/Datalog) family. It started as a fork of [Logica](https://logica.dev/), and is more than a rewrite in Rust: the language itself was [adapted for AI agents](#made-for-ai-agents), made safe to run on code nobody has reviewed yet, and made to give the same answer on every engine. Full documentation: **<https://synalinks.github.io/synalog/>**. Deciding whether it belongs in your stack? Read [Why Synalog](https://synalinks.github.io/synalog/why/).

## At a glance

`revenue.l` computes what each customer brought in, leaving out refunded orders. The tables come first, with their types, generated from the database. Each rule after them has `@Assert` lines saying what must be true of its result:

```python synalog
# The tables: `synalog discover` writes them from the database.
Orders(id:, customer:, quantity:, price:, discount:) :-
  orders(id:, customer:, quantity:, price:, discount:),
  id ~ Int, customer ~ Str, quantity ~ Int, price ~ Int, discount ~ Int;
Refunds(id:) :- refunds(id:), id ~ Int;

# An order, and what makes it a valid one.
@Assert(Order, valid: "∀ i c q p d, Order i c q p d → q ≥ 1 ∧ 0 ≤ d ∧ d < p");
Order(id:, customer:, quantity:, price:, discount:) :- Orders(id:, customer:, quantity:, price:, discount:);

# What an order brings in, unless it was refunded: arithmetic and logic in one rule.
@Assert(Net,
  positive: "∀ i c n, Net i c n → n > 0",
  kept:     "∀ i c n, Net i c n → ¬ Refunds i");
Net(id:, customer:, net:) :-
  Order(id:, customer:, quantity:, price:, discount:),
  ~Refunds(id:),
  net == quantity * price - discount;

# What each customer brings in.
@Assert(Revenue,
  positive: "∀ c t, Revenue c t → t > 0",
  one_row:  "∀ c t u, Revenue c t → Revenue c u → t = u");
@OrderBy(Revenue, "total DESC");
Revenue(customer:, total? += net) distinct :- Net(customer:, net:);
```

```
$ synalog revenue.l verify --load orders=orders.csv --load refunds=refunds.csv
✓ 6 declared types match the database
✓ Order.valid holds
✓ Net.positive holds
  proved whatever the data, if Order.valid holds and orders.discount and orders.price and orders.quantity hold 64-bit integers and orders.id and refunds.id hold values of one type and collation
...
```

`Order.valid` is a fact about the data: only the data can confirm it. The rest follows from the rules. As long as order lines are valid, no order nets zero or less and no customer's revenue does either, whatever rows arrive tomorrow. Synalog proved it through a multiplication, a negation and a sum, and says exactly what the proof takes for granted.

Now a mistake, `net == price - discount * quantity`. The proof is gone, and the data shows why:

```
✗ Net.positive is violated: ∀ i c n, Net i c n → n > 0
  1 counterexample:
+---+-------+-----+
| i | c     | n   |
+---+-------+-----+
| 3 | "bob" | -55 |
+---+-------+-----+
1 row
```

`synalog revenue.l run Revenue` refuses to answer until it is fixed, instead of returning a plausible wrong total.

## Formal verification

Three things are verified, each at its own time:

<div align="center">

| What | When | How |
|---|---|---|
| **The program** is well formed: every variable has a value, negation and aggregation are safe, recursions have a base case and a depth, names, columns and types exist and agree | before any SQL is generated | the [verifier](https://synalinks.github.io/synalog/verification/), which reports every error at once and says how to fix each |
| **The results** satisfy what you state with [`@Assert`](#assertions): a key, a reference, a bound, a total, transitivity | on `verify`, without reading the rows when there is a proof | the [Z3](https://github.com/Z3Prover/z3) theorem prover, else a search of the data for counterexamples |
| **Synalog itself**: the algorithms behind the recursion and negation checks, execution order, pagination and the quoting of text into SQL | in Synalog's own test suite | proofs checked by [Verus](https://github.com/verus-lang/verus) |

</div>

Assertions are first-order statements in the notation of [Lean](https://lean-lang.org/), a different language from the rules, so a mistake made in one is unlikely to be repeated in the other.

**What a proof covers.** Joins, negation, conditions, `+`, `-` and `*` of integers, sums, counts, minimums and maximums. Recursion, division, and calculations on decimals or floats are not proved: assertions about them are checked on the data, where holding means that no counterexample is *there*. `verify` always says which of the two you got. Proofs work on every engine but BigQuery. No proof can tell whether "revenue" means what your finance team means: that part stays yours to review.

### Assertions

A rule says how to compute a predicate; an assertion says what the result must satisfy. `@Assert` takes the predicate, then one named property per argument, each a first-order statement written as a [Lean](https://lean-lang.org/) proposition. In a statement, predicates take their arguments by position, as in Lean: applied to all its columns, `Revenue c r` is a relation, true when that row exists; applied to all but the last, `Revenue c` is a function returning the last column.

```python synalog
Orders(order_id:, customer_id:, amount:, status:) :-
  orders(order_id:, customer_id:, amount:, status:),
  order_id ~ Int, customer_id ~ Int, amount ~ Int, status ~ Str;
Customers(customer_id:, country:) :-
  customers(customer_id:, country:),
  customer_id ~ Int, country ~ Str;

# What was delivered to each customer.
@Assert(Revenue,
  one_row_per_customer: "∀ c r s, Revenue c r → Revenue c s → r = s",
  known_customer:       "∀ c r, Revenue c r → ∃ k, Customers c k",
  positive:             "∀ c, Revenue c > 0");
@OrderBy(Revenue, "customer_id");
Revenue(customer_id:, revenue? += amount) distinct :-
  Orders(customer_id:, amount:, status: "delivered");
```

Synalog proves a statement when it can. Otherwise it searches the database for counterexamples, and reports the rows that break it. Here the data holds an order from customer 12, who is not in `customers`:

```
$ synalog shop.l verify --load orders=orders.csv --load customers=customers.csv
✓ 6 declared types match the database
✓ Revenue.one_row_per_customer holds
  proved whatever the data, if orders.amount holds 64-bit integers and orders.status holds text without a collation
✗ Revenue.known_customer is violated: ∀ c r, Revenue c r → ∃ k, Customers c k
  1 counterexample:
+----+----+
| c  | r  |
+----+----+
| 12 | 20 |
+----+----+
1 row
✓ Revenue.positive holds
```

`run` refuses the program until the rule or the assertion is fixed. Every symbol has an ASCII spelling (`forall`, `exists`, `->`, `/\`, `\/`, `not`, `<=`, `!=`), and `∑ x, t` (`sum x, t`) states totals, such as `∑ c, Share c = 1`.

<div align="center">

| Property | Statement | Catches |
|---|---|---|
| A key | `∀ c r s, Revenue c r → Revenue c s → r = s` | a join that duplicates rows, a missing `distinct` |
| A reference | `∀ c r, Revenue c r → ∃ k, Customers c k` | orphan rows, a filter applied on one side only |
| A bound | `∀ c, 0 ≤ Share c ∧ Share c ≤ 1` | a wrong denominator, an integer division |
| A total | `∑ c, Share c = 1` | rows lost or counted twice |
| Transitivity | `∀ x y z, Ancestor x y → Ancestor y z → Ancestor x z` | a recursion that stops too early |
| A period | `∀ p t f u, MemberOf p t f u → f < u` | an interval closed before it opens |

</div>

`verify` first looks for a proof, that no data can break it, and says `proved whatever the data, if ...` when it finds one. An assertion that only `holds` was checked on the data: it has no counterexample *there*, so run it on representative data. The statement language, what can be proved and the statuses are in [Assertions](https://synalinks.github.io/synalog/assertions/).

### Proofs with Z3

`verify` hands each assertion to Z3 before it looks at the data; there is nothing to write or to turn on. It can, for instance, tell whether a rule may replace another:

```python synalog
# The table: `Required` marks a column that is never null.
Lines(id:, quantity:, price:, discount:) :-
  lines(id:, quantity:, price:, discount:),
  id ~ Required(Int), quantity ~ Required(Int), price ~ Required(Int), discount ~ Required(Int);

# The rule in use, and the simpler one meant to replace it.
Old(id:, total: quantity * price - quantity * discount) :- Lines(id:, quantity:, price:, discount:);
@Assert(New, same_as_old: "∀ i t, New i t ↔ Old i t");
New(id:, total: quantity * (price - discount)) :- Lines(id:, quantity:, price:, discount:);
```

```
$ synalog same.l verify --load lines=lines.csv
✓ 4 declared types match the database
✓ New.same_as_old holds
  proved whatever the data, if lines.discount and lines.price and lines.quantity hold 64-bit integers and lines.discount is never null and lines.id is never null and lines.price is never null and lines.quantity is never null
```

The two rules agree on every row there could be, not only on those of `lines.csv`. Without `Required` there is no proof, and [`prove`](#python-api) says why: a null equals nothing, not even another null. From Python, it answers without any database:

```python
>>> synalog.prove(source, "New", "same_as_old")["proved"]
True
```

An assertion about the data itself, such as `Order.valid` in the first example, cannot follow from the rules. It is checked on the data, and the proofs that rely on it name it.

## Logic and arithmetic together

SQL makes logic hard to write, and classical logic languages are weak at arithmetic. Synalog has both in one rule, and later rules build on earlier ones:

<div align="center">

| To express | Write |
|---|---|
| Joins, alternatives, negation | `Orders(id:, amount:), ~Refund(id:)`, and a pipe between alternatives |
| Arithmetic and conditions | `net == quantity * price - discount`, `if amount > 1000 then "large" else "small"` |
| Totals, averages, top-k, shares | `total? += net`, `average? Avg= net`, `best? ArgMax= name -> net` |
| [Chains over many hops](#recursion): hierarchies, shortest paths, bills of materials | `@Recursive(Reports, 20)`, with costs or quantities computed along the way |
| [Time](#temporal-data): periods, "active today", as it was in March | `valid_from <= date, date < valid_to` |
| [The best choice under constraints](https://synalinks.github.io/synalog/language/constrained-search/): schedules, assignments, budgets | `couldbe`, `cantbe` and `shouldbe` rules, given to a built-in solver |

</div>

The arithmetic is meant to be the same everywhere. Division keeps its fraction (`7 / 2` is `3.5`), an integer too large for the database is an error rather than a wrong number, and rounding, nulls and text conversions follow one rule on all engines, tested on each but BigQuery.

### Constrained search with Clingo

A rule derives what follows from the facts. A constrained search *chooses*: which items to pack, who works when, which color each region gets. `couldbe` says what may be chosen, `cantbe` what no answer may do, `shouldbe` what makes an answer better. Here, the most valuable bag of 11 kg at most:

```python synalog
# The table: what could go in the bag. In a project, it is read from the database.
Item(name: "tent",  weight: 5, value: 10);
Item(name: "stove", weight: 3, value: 7);
Item(name: "rope",  weight: 4, value: 3);
Item(name: "food",  weight: 6, value: 9);

# The problem: any item may be picked, 11 kg at most, the most value.
Pick(name:) couldbe :- Item(name:);
Weight(total:) :- total == ISum{ name -> w :- Pick(name:), Item(name:, weight: w) };
Value(total:) :- total == ISum{ name -> v :- Pick(name:), Item(name:, value: v) };
TooHeavy() cantbe :- Weight(total:), total > 11;
Best() = Max{ v :- Value(total: v) } shouldbe;

@ConstrainedSearch(Bags, models_limit: 100);
Bags() = Clingo(["Item", "Pick", "Weight", "Value", "TooHeavy", "Best"], []);

# Each answer is better than the one before: the last is the best.
Last(id? Max= m.model_id) distinct :- m in Bags();

@OrderBy(Bag, "name");
Bag(name:, weight:, value:) :-
  ExtractClingoCall(name, predicate: "Pick", model_id: id) == Bags(), Last(id:),
  Item(name:, weight:, value:);

# What it weighs, checked.
@Assert(BagWeight, fits: "∀ w, BagWeight w → w ≤ 11");
BagWeight(total? += weight) distinct :- Bag(weight:);
```

```
$ synalog bag.l run Bag
+------+--------+-------+
| name | weight | value |
+------+--------+-------+
| food | 6      | 9     |
| tent | 5      | 10    |
+------+--------+-------+
2 rows
```

The solver runs inside Synalog, on your machine, and other rules and assertions use its answer like any table. See [Constrained search](https://synalinks.github.io/synalog/language/constrained-search/) for its limits: it works on whole numbers, and the number of answers has to be bounded.

## No additional infrastructure

```bash
pip install synalog
```

- **Everything is in the package**: the compiler, the verifier, the Z3 prover, the Clingo solver, and DuckDB to run on. There is no service to deploy and no account to create.
- **It runs where your data is.** Rules compile to SQL for DuckDB, SQLite, PostgreSQL, BigQuery, Trino, Presto, Databricks, ClickHouse and MySQL. Rows are not copied to another system, and scale is that of your engine. (Only a constrained search reads rows out: those you give to its solver, on your machine.)
- **Files are enough to start**: `synalog load data/*.csv` turns csv, json or parquet files into a local database.
- **A knowledge graph without a graph database**: entities and relationships are rules over your existing tables, always as fresh as they are. See [Knowledge graphs](https://synalinks.github.io/synalog/knowledge-graphs/).
- **Your tables are never modified.** When a query needs intermediate tables, for some recursions or on request (`@Ground`), they are temporary, or in a schema of Synalog's own, `synalog_home`.

DuckDB, SQLite and PostgreSQL work out of the box. The others need only their Python driver, such as `pip install 'synalog[trino]'`.

## Made for AI agents

An agent writing SQL directly fails silently: a wrong total looks like a right one. Synalog kept Logica's core and changed the language around that problem.

**Adapted to how agents work**
- **Columns are always named**: `Orders(amount:)`, never the third argument. Logica allows both; positions are where agents slip.
- **Errors are instructions**: each says what is wrong and what to write instead, so the agent corrects itself before a query runs.
- **The contract comes first**: the agent states what must hold with `@Assert`, then writes rules until it does.
- **Knowledge accumulates**: "active customer" or "revenue" is defined once, as a named and described rule that later questions reuse, and every answer traces back to the source tables.
- **Results fit a context window**: every predicate can be read page by page, in a stable order.

**Safe on code nobody reviewed**
- **No raw SQL**: the escape hatch is refused, by the verifier and by the compiler. Text and type names cannot break out of the query; the quoting is proved correct.
- **No endless recursion**: each one declares a depth, and stops earlier when nothing changes.
- **No write to your tables**: a query writes only to Synalog's own schema.
- **Data stays data**: values from the database appear in reports quoted and escaped, never as text an agent could take for an instruction. Secrets are refused in project files.

**Robust across engines**
- **One meaning everywhere**: nulls, NaN, ties, rounding, text conversions and the order of lists follow one rule, where engines each have their own. The same programs run on eight live engines in the test suite, and their results are compared.
- **An error, not a wrong number**: an integer that overflows, or a text that is not a number, stops the query on every engine.
- **Types are checked**: declared or read from the database, a column used as the wrong type is refused before any data is read.

Checking and compiling take milliseconds, so all this fits in an agent's inner loop: parsing is **~52x** and compiling **~51x** faster than Logica in Python ([Benchmark](#benchmark)).

## Installation

```bash
pip install synalog
```

Or with [uv](https://docs.astral.sh/uv/): `uv add synalog` (or `uv pip install synalog`). The CLI also runs without installing via `uvx synalog`.

Requires Python 3.10+. Wheels are published for Linux (glibc: x86_64, x86, aarch64, armv7, s390x, ppc64le; musl: x86_64, x86, aarch64, armv7), Windows (x64, x86, aarch64) and macOS (x86_64, aarch64).

## Command-line interface

Installing the package also installs a `synalog` command (also available as `python -m synalog`):

```bash
synalog program.l run Predicate        # execute and print a table
synalog program.l run Predicate --csv  # execute and print CSV
synalog program.l verify               # prove the @Assert statements, or check them on the data
```

`run` and `verify` validate the whole program first and exit 1 with the verifier's errors if it is invalid, so verification always happens before any SQL is produced or executed. `run` also checks the program's [assertions](#assertions) against the database, and exits 1 with a few counterexamples if one is violated.

```
$ synalog program.l run EngineeringTeam
+---------+--------+
| name    | salary |
+---------+--------+
| Alice   | 75000  |
| Charlie | 80000  |
+---------+--------+
2 rows
```

- `-` as the file reads the program from stdin; `-c PROGRAM` passes the program text inline, like `python -c`.
- `--engine` is the SQL dialect the program runs on (default: the project's engine, else `duckdb`).
- `--limit` / `--offset` paginate the result.
- `--csv` (with `run`) prints results as CSV instead of the rendered table.
- `--search REGEX` (with `run`) keeps only rows where some column matches the regular expression `REGEX`, e.g. `synalog program.l run Customers --search "(?i)acme"`.
- `run` executes on `duckdb` (the default), `sqlite` (stdlib) or `psql` (in a [project](#projects-synalogtoml) connected to it) out of the box: synalog depends on duckdb and on psycopg with its bundled libpq, on macOS and Linux alike. For other engines, install their driver (`pip install 'synalog[trino]'`, ...) or compile in Python with `synalog.compile` and run the SQL with your own client.
- `import path.to.file.Pred;` statements resolve `path/to/file.l` against the program file's directory, then the current directory; pass `--import-root DIR` (repeatable) to search elsewhere.
- `synalog load data/*.csv` loads the data files of a [project](#projects-synalogtoml) (csv, tsv, json, jsonl, parquet) once, as tables of its own database, `data.duckdb`. Outside a project, `--load TABLE=PATH` (repeatable) loads a file in memory before running, e.g. `synalog senior.l run Senior --load employees=employees.csv`.

### Projects: `synalog.toml`

A folder with a `synalog.toml` is a project. Its `[connection]` says which database its programs run on, as plain fields. Commit it:

```toml
[connection]
engine = "psql"
host = "db.example.com"
port = 5432
database = "sales"
user = "analyst"
schema = "public"
```

Secrets never go in the file (synalog refuses it). Each comes from the environment as `SYNALOG_<ENGINE>_<FIELD>` (`SYNALOG_PSQL_PASSWORD`, `SYNALOG_DATABRICKS_ACCESS_TOKEN`), or `GOOGLE_APPLICATION_CREDENTIALS` for BigQuery, usually from the project's `.env`, kept out of git.

Inside the project (from the program's folder or the current directory, and their parents):

- `run` and `verify` use its engine and connection, and imports resolve from its folder.
- `synalog discover` writes its `tables/`, one file per table of the database.
- `synalog connect <engine> key=value ...` writes the connection: the non-secret fields to `synalog.toml`, the secret ones to `.env`. `synalog connect` shows it (secrets hidden) and `synalog connect clear` removes it.

The project's file is the only place a connection comes from: `--engine` chooses the dialect, and a remote engine runs only through the project's connection to it. The fields of every engine are in `synalog.project.ENGINES`.

## Python API

```python
import duckdb
import synalog

source = """
Employee(name: "Alice", department: "Engineering", salary: 75000);
Employee(name: "Bob", department: "Marketing", salary: 65000);
Employee(name: "Charlie", department: "Engineering", salary: 80000);

@Assert(EngineeringTeam, employed: "∀ n s, EngineeringTeam n s → ∃ d, Employee n d s");
@OrderBy(EngineeringTeam, "name");
EngineeringTeam(name:, salary:) :- Employee(name:, department: "Engineering", salary:);
"""

errors, warnings = synalog.check(source)
assert errors == []

sql = synalog.compile(source, "EngineeringTeam")
rows = duckdb.sql(sql).fetchall()
# [('Alice', 75000), ('Charlie', 80000)]
```

`compile` returns plain SQL: run it with any database driver (`sqlite3`, `duckdb`, `psycopg`, `google-cloud-bigquery`, etc.).

### `parse(source, file_name=None, engine=None, import_root=None) -> str`

Parse source and return the AST as a JSON string.

```python
ast = synalog.parse(source)
```

### `compile(source, predicate, limit=None, offset=None, engine=None, import_root=None, types=None, project=None) -> str`

Compile a single predicate to SQL. `limit` is combined with the `@Limit` directive: `actual = min(limit, @Limit)`.

```python
sql = synalog.compile(source, "TopCustomers", limit=20, offset=40)
```

### `search(source, predicate, pattern, limit=None, offset=None, engine=None, import_root=None, types=None, project=None) -> str`

Compile a predicate to SQL that keeps only rows where **some column matches the regular expression `pattern`** (the per-column conditions are OR-ed, each column cast to text). The regex is evaluated by the target engine's native operator (`~` on PostgreSQL, `REGEXP` on SQLite, `regexp_matches` on DuckDB, `match` on ClickHouse, `REGEXP_LIKE` elsewhere). It is *not* a SQL `LIKE` pattern. `limit`/`offset` apply to the filtered rows.

```python
sql = synalog.search(source, "Customers", "(?i)acme", limit=20)
```

### `compile_all(source, engine=None, import_root=None, types=None, project=None) -> dict[str, str]`

Compile every defined predicate in the program. Returns a mapping `predicate_name -> sql`.

```python
sqls = synalog.compile_all(source)
for name, sql in sqls.items():
    print(name, sql)
```

### `execute(source, predicate, engine=None, project=None, import_root=None, limit=None, offset=None, pattern=None, assertion=None, loads=()) -> tuple[list[str], list[tuple]]`

Run a predicate on its database (the program's or project's engine and connection) and return `(columns, rows)`. Each recursion stops as soon as a step changes nothing, so it costs the steps its data needs, whatever the depth `@Recursive` declares. `plan()` returns the same steps for a host that runs them itself.

```python
columns, rows = synalog.execute(source, "TopCustomers", limit=20)
```

### `check(source, engine=None, import_root=None, assertions=True, project=None) -> tuple[list[str], list[str]]`

Run structural validation. Returns the error messages and the warning messages, as two lists. The program is valid when there is no error; warnings do not make it invalid. Inside a project whose `synalog.toml` has a `[connection]` (the current directory's, or the folder `project` names), it also runs the program's `@Assert` statements against the database and reports each violated one as an error; `assertions=False` keeps it offline.

```python
errors, warnings = synalog.check(source)
if errors:
    for e in errors:
        print(e)
```

### `assertions(source, engine=None, import_root=None) -> list[dict]`

Every `@Assert` of the program and where it stands, in source order: `predicate`, `name`, `statement` and `status` (`pending`, `unchecked` or `unsupported`), among other keys.

```python
for a in synalog.assertions(source):
    print(f"{a['predicate']}.{a['name']}: {a['status']}")
```

### `counterexamples(source, predicate, name, limit=None, offset=None, engine=None, import_root=None, types=None, project=None) -> str`

Compile the search for an assertion's counterexamples to SQL, to run anywhere. The assertion holds on a database when the query returns no row there.

```python
sql = synalog.counterexamples(source, "Revenue", "known_customer", limit=5)
rows = duckdb.sql(sql).fetchall()   # [] when the assertion holds
```

### `prove(source, predicate, name, engine=None, import_root=None, seconds=10.0, types=None) -> dict`

Whether an assertion holds whatever the data, by the rules alone or given other assertions. It reads no database. `proved` is the answer, `given` and `assuming` what it relies on, and `detail` why there is no proof.

```python
synalog.prove(source, "Revenue", "positive")["proved"]
```

All of these functions accept an optional `engine` keyword, the SQL dialect to compile for (one of `sqlite`, `duckdb`, `bigquery`, `psql`, `presto`, `trino`, `databricks`, `clickhouse`, `mysql`; default `duckdb`) and an optional `import_root` keyword listing directories where `import` statements look up `.l` files (default: the current directory). They raise `ValueError` on syntax or compilation errors.

## Language overview

A Synalog program is a single `.l` file or a **project**: a folder with a `synalog.toml`, holding one predicate per file in `tables/`, `entities/`, `relationships/`, `rules/` and `utils/`:

```
shop/
├── data/orders.csv               # local data files, loaded with synalog load
├── tables/orders.l               # the data: one file per database table
├── entities/customer.l           # entities extracted from tables
├── entities/order_status.l
├── relationships/                # relationships join entities
├── rules/customer_revenue.l      # insights derived from entities and relationships
├── rules/top_customers.l
├── utils/                        # functions the other files share
└── synalog.toml                  # the project's name, description and database
```

Each file is named after its predicate and opens with front matter (`name`, the predicate; `description`, what its rows are), then imports what it builds on by folder, file and predicate, then orders its predicate with `@OrderBy`. A database table is referenced by its lowercase database name in `tables/`, and everything else builds on the PascalCase predicate that maps it:

`tables/orders.l`

```python synalog
---
name: Orders
description: One row per order, with its customer, amount and status.
---
@OrderBy(Orders, "order_id");
Orders(order_id:, customer_id:, amount:, status:) :-
  orders(order_id:, customer_id:, amount:, status:),
  order_id ~ Int, customer_id ~ Int, amount ~ Float, status ~ Str;
```

`entities/customer.l`

```python synalog
---
name: Customer
description: Every customer who placed at least one order.
---
import tables.orders.Orders;

@Assert(Customer, has_ordered: "∀ c, Customer c → ∃ o a s, Orders o c a s");
@OrderBy(Customer, "customer_id");
Customer(customer_id:) distinct :- Orders(customer_id:);
```

`rules/customer_revenue.l`

```python synalog
---
name: CustomerRevenue
description: Total amount ordered by each customer, all statuses included.
---
import entities.customer.Customer;
import tables.orders.Orders;

@Assert(CustomerRevenue,
  one_row: "∀ c t u, CustomerRevenue c t → CustomerRevenue c u → t = u",
  everyone: "∀ c, Customer c → ∃ t, CustomerRevenue c t");
@OrderBy(CustomerRevenue, "customer_id");
CustomerRevenue(customer_id:, total? += amount) distinct :-
  Customer(customer_id:), Orders(customer_id:, amount:);
```

Imports resolve from the project's folder, so every file runs on its own: `synalog rules/customer_revenue.l run CustomerRevenue`. The examples below show the language itself, each with the tables it reads.

### Tables and types

A table is declared once, before anything uses it: a predicate naming the database table, its columns, and their types with `~`. [`synalog discover`](https://synalinks.github.io/synalog/cli/#discover) writes these declarations from the database, and `verify` compares them with it:

```python synalog
Payments(id:, amount:, method:) :-
  payments(id:, amount:, method:),
  id ~ Required(Int), amount ~ Decimal(12, 2), method ~ Str;
```

<div align="center">

| Type | Values |
|---|---|
| `Int`, `Float`, `Decimal(12, 2)`, `Num` | whole numbers, approximate ones, exact ones, any of them |
| `Str`, `Bool`, `Time` | text, booleans, dates and times |
| `[Str]`, `{city: Str, zip: Int}` | lists and records |
| `Required(Int)` | a type, and never null |

</div>

A column used where its type cannot go, such as `method + 1`, is an error before any data is read. The rules built on a table need no types: theirs are inferred. Assertions go on those rules, not on the tables, which are generated.

### Named arguments

Synalog uses **named arguments only** (no positional arguments). The left side of `:` is the column name, the right side is the variable:

```python synalog
Orders(order_id:, amount:) :- orders(order_id:, amount:), order_id ~ Int, amount ~ Float;

# column "amount" bound to variable "total"
@Assert(LargeOrder, large: "∀ o t, LargeOrder o t → t > 100");
LargeOrder(order_id:, total:) :- Orders(order_id:, amount: total), total > 100;

# shorthand: column and variable share the same name
@Assert(SmallOrder, not_large: "∀ o a, SmallOrder o a → ¬ LargeOrder o a");
SmallOrder(order_id:, amount:) :- Orders(order_id:, amount:), amount <= 100;
```

### Variables and expressions

Variables are defined with `==`. Arithmetic, string and comparison operators are supported:

```python synalog
Orders(order_id:, amount:) :- orders(order_id:, amount:), order_id ~ Int, amount ~ Float;

@Assert(OrderWithTax, adds_tax: "∀ o a t, Orders o a → OrderWithTax o t → t ≥ a");
OrderWithTax(order_id:, total:) :-
  Orders(order_id:, amount:),
  total == amount * 1.10;
```

**Operators**: `+`, `-`, `*`, `/`, `^` (power), `%` (modulo), `++` (string concat), `==`, `!=`, `<`, `>`, `<=`, `>=`, `&&`, `||`, `!`, `in`, `is null`, `is not null`.

### Aggregation

Aggregation uses the `distinct` keyword and special operators in the rule head:

```python synalog
Orders(order_id:, amount:) :- orders(order_id:, amount:), order_id ~ Int, amount ~ Float;
Products(name:, price:) :- products(name:, price:), name ~ Str, price ~ Float;
Sales(name:, revenue:) :- sales(name:, revenue:), name ~ Str, revenue ~ Float;

# Sum
@Assert(Revenue, one_row: "∀ t u, Revenue t → Revenue u → t = u");
Revenue(total? += amount) distinct :- Orders(amount:);

# Count
@Assert(OrderCount, positive: "∀ n, OrderCount n → n ≥ 1");
OrderCount(n? += 1) distinct :- Orders(order_id:);

# Min / Max
@Assert(Cheapest, least: "∀ m n p, Cheapest m → Products n p → m ≤ p");
Cheapest(min_price? Min= price) distinct :- Products(price:);
@Assert(Priciest, greatest: "∀ m n p, Priciest m → Products n p → m ≥ p");
Priciest(max_price? Max= price) distinct :- Products(price:);

# Average
@Assert(AvgOrder, positive: "∀ a, AvgOrder a → a > 0");
AvgOrder(avg? Avg= amount) distinct :- Orders(amount:);

# Collect into list / set
@Assert(AllNames, one_row: "∀ n m, AllNames n → AllNames m → n = m");
AllNames(names? List= name) distinct :- Products(name:);
@Assert(UniqueNames, one_row: "∀ n m, UniqueNames n → UniqueNames m → n = m");
UniqueNames(names? Set= name) distinct :- Products(name:);

# Value with max/min key
@Assert(TopSeller, sells: "∀ n, TopSeller n → ∃ r, Sales n r");
TopSeller(name? ArgMax= name -> revenue) distinct :- Sales(name:, revenue:);
```

### Logical operators

```python synalog
Users(user_id:, country:) :- users(user_id:, country:), user_id ~ Int, country ~ Str;
Logins(user_id:, day:) :- logins(user_id:, day:), user_id ~ Int, day ~ Str;
Referrals(user_id:, tier:) :- referrals(user_id:, tier:), user_id ~ Int, tier ~ Str;

# Conjunction (AND), comma
@Assert(FrenchLogin, logged_in: "∀ u d, FrenchLogin u d → Logins u d");
FrenchLogin(user_id:, day:) :- Users(user_id:, country: "FR"), Logins(user_id:, day:);

# Disjunction (OR), pipe
@Assert(Known, every_login: "∀ u d, Logins u d → Known u");
Known(user_id:) distinct :- Logins(user_id:) | Referrals(user_id:);

# Negation (NOT), tilde
@Assert(Inactive, never_logged_in: "∀ u d, Inactive u → ¬ Logins u d");
Inactive(user_id:) :- Users(user_id:), ~Logins(user_id:);
```

Multiple rule definitions for the same predicate combine results (union):

```python synalog
Orders(order_id:, user_id:, amount:) :-
  orders(order_id:, user_id:, amount:),
  order_id ~ Int, user_id ~ Int, amount ~ Float;
Referrals(user_id:, tier:) :- referrals(user_id:, tier:), user_id ~ Int, tier ~ Str;

@Assert(HighValue, known: "∀ u, HighValue u → (∃ o a, Orders o u a) ∨ (∃ r, Referrals u r)");
HighValue(user_id:) :- Orders(user_id:, amount:), amount > 10000;
HighValue(user_id:) :- Referrals(user_id:, tier: "vip");
```

### Conditionals

```python synalog
Orders(order_id:, amount:) :- orders(order_id:, amount:), order_id ~ Int, amount ~ Float;

@Assert(OrderSize, every_order: "∀ o a, Orders o a → ∃ s, OrderSize o s");
OrderSize(order_id:, size:) :-
  Orders(order_id:, amount:),
  size == (if amount > 1000 then "large"
           else if amount > 100 then "medium"
           else "small");
```

### Directives

Directives control predicate behavior and **must be placed before** the rule definition:

```python synalog
Orders(customer_id:, amount:) :- orders(customer_id:, amount:), customer_id ~ Int, amount ~ Float;

@Assert(TopCustomers, has_ordered: "∀ c t, TopCustomers c t → ∃ a, Orders c a");
@OrderBy(TopCustomers, "total", "DESC");
@Limit(TopCustomers, 10);
TopCustomers(customer_id:, total? += amount) distinct :- Orders(customer_id:, amount:);
```

<div align="center">

| Directive | Purpose |
|-----------|---------|
| `@OrderBy(Pred, col1, ...)` | Sort order. Append `"DESC"` for descending |
| `@Limit(Pred, n)` | Maximum number of rows |
| `@Key(Pred, col1, ...)` | Columns no two rows share the values of |
| `@Recursive(Pred, n)` | Allow recursion, up to `n` steps |
| `@Ground(Pred)` | Force materialization before dependents |
| `@ConstrainedSearch(Pred, models_limit: n)` | Bound a [constrained search](https://synalinks.github.io/synalog/language/constrained-search/) |
| `@Assert(Pred, name: "statement")` | Property the predicate must satisfy, see [Assertions](#assertions) |

</div>

### Functors

Functors let you reuse predicate logic by parameterizing input predicates:

```python synalog
Orders(user_id:, amount:) :- orders(user_id:, amount:), user_id ~ Int, amount ~ Float;
Segment(segment_id:, user_id:) :- segments(segment_id:, user_id:), segment_id ~ Str, user_id ~ Int;

EnterpriseCustomers(segment_id:, user_id:) :- Segment(segment_id:, user_id:), segment_id == "enterprise";
SMBCustomers(segment_id:, user_id:) :- Segment(segment_id:, user_id:), segment_id == "smb";

# Define a reusable pattern
@Assert(SegmentRevenue, one_row: "∀ s r u, SegmentRevenue s r → SegmentRevenue s u → r = u");
@OrderBy(SegmentRevenue, "segment_id");
SegmentRevenue(segment_id:, total? += amount) distinct :-
  Segment(segment_id:, user_id:),
  Orders(user_id:, amount:);

# Apply to different segments
@Assert(EnterpriseRevenue, enterprise: "∀ s r, EnterpriseRevenue s r → ∃ u, EnterpriseCustomers s u");
EnterpriseRevenue := SegmentRevenue(Segment: EnterpriseCustomers);
@Assert(SMBRevenue, smb: "∀ s r, SMBRevenue s r → ∃ u, SMBCustomers s u");
SMBRevenue := SegmentRevenue(Segment: SMBCustomers);
```

### Recursion

Recursive predicates compute transitive closures, for example finding all managers above an employee:

```python synalog
Employees(employee_id:, manager_id:) :- employees(employee_id:, manager_id:), employee_id ~ Int, manager_id ~ Int;

# Base case: direct manager
@Assert(AllManagers,
  direct: "∀ e m, Employees e m → AllManagers e m",
  transitive: "∀ x y z, AllManagers x y → AllManagers y z → AllManagers x z");
@Recursive(AllManagers, 20);
AllManagers(employee_id:, manager_id:) :- Employees(employee_id:, manager_id:);

# Recursive case: manager's managers
AllManagers(employee_id:, manager_id:) :-
  AllManagers(employee_id:, manager_id: intermediate),
  Employees(employee_id: intermediate, manager_id:);
```

Useful for: referral chains, org charts, product taxonomies, bill of materials.

### Shortest paths

Find shortest paths in weighted graphs by enumerating route costs recursively, then keeping the minimum per destination with a `Min=` aggregation:

```python synalog
ShippingRoutes(origin:, destination:, cost:) :-
  shipping_routes(origin:, destination:, cost:),
  origin ~ Str, destination ~ Str, cost ~ Float;

# Enumerate route costs from the origin, hop by hop.
@Recursive(RouteCost, 10);
RouteCost(destination:, cost:) :-
  ShippingRoutes(origin: "warehouse_main", destination:, cost:);
RouteCost(destination:, cost: total) :-
  RouteCost(destination: hub, cost: hub_cost),
  ShippingRoutes(origin: hub, destination:, cost:),
  total == hub_cost + cost;

# Keep the cheapest cost per destination.
@Assert(ShippingCost, cheapest: "∀ d t c, ShippingCost d t → RouteCost d c → t ≤ c");
@OrderBy(ShippingCost, "destination");
ShippingCost(destination:, total? Min= cost) distinct :- RouteCost(destination:, cost:);
```

### Temporal data

When working with timestamps or dates, always convert to string first:

```python synalog
Orders(order_id:, created_at:) :- orders(order_id:, created_at:), order_id ~ Int, created_at ~ Time;

@Assert(MonthlyOrders, one_row: "∀ m n k, MonthlyOrders m n → MonthlyOrders m k → n = k");
@OrderBy(MonthlyOrders, "month");
MonthlyOrders(month:, count? += 1) distinct :-
  Orders(created_at:),
  month == Substr(ToString(created_at), 1, 7);

# Filter by date range
@Assert(RecentOrders, ordered: "∀ o, RecentOrders o → ∃ d, Orders o d");
RecentOrders(order_id:) :-
  Orders(order_id:, created_at:),
  ToString(created_at) >= "2024-01-01";
```

`Today(date:)` (today's date as `"YYYY-MM-DD"`) and `Now(timestamp:)` (the current instant as the engine's native timestamp) are built-in concepts. They are inlined per dialect by the compiler, with no runtime table needed, so they work on every engine. `Now` is the most precise value; derive coarser parts (date, time, hour) from it through the `ToString` → `Substr` pipeline. Join against `Today` whenever a rule needs "today":

```python synalog
Orders(order_id:, created_at:) :- orders(order_id:, created_at:), order_id ~ Int, created_at ~ Time;

@Assert(ThisMonthOrders, ordered: "∀ o d, ThisMonthOrders o d → Orders o d");
@OrderBy(ThisMonthOrders, "order_id");
ThisMonthOrders(order_id:, created_at:) :-
  Orders(order_id:, created_at:),
  Today(date:),
  Substr(ToString(created_at), 1, 7) == Substr(date, 1, 7);
```

They are reserved names: you cannot redefine, extend, or update them.

### Knowledge graphs

Entities and relationships become node and edge concepts, and rules traverse them. Edges join **through** the node concepts rather than the raw table, so a filter on a node applies to every edge built on it:

```python synalog
Employees(person_id:, name:, profile_url:, department_id:) :-
  employees(person_id:, name:, profile_url:, department_id:),
  person_id ~ Int, name ~ Str, profile_url ~ Str, department_id ~ Int;
Departments(department_id:) :- departments(department_id:), department_id ~ Int;

@OrderBy(Department, "department_id");
Department(department_id:) distinct :- Departments(department_id:);

@Assert(Person, one_row: "∀ p n u m v, Person p n u → Person p m v → n = m ∧ u = v");
@OrderBy(Person, "person_id");
Person(person_id:, name:, profile_url:) distinct :- Employees(person_id:, name:, profile_url:);

@Assert(WorksIn, known_nodes: "∀ p d, WorksIn p d → (∃ n u, Person p n u) ∧ Department d");
@OrderBy(WorksIn, "person_id");
WorksIn(person_id:, department_id:) distinct :-
  Person(person_id:),
  Department(department_id:),
  Employees(person_id:, department_id:);
```

Relationships with a lifetime carry it as a half-open interval `[valid_from, valid_to)`, using `"9999-12-31"` as the open end so ISO strings compare correctly, and `Today` supplies the clock for point-in-time questions:

```python synalog
Employments(person_id:, company_id:, role:, valid_from:, valid_to:) :-
  employments(person_id:, company_id:, role:, valid_from:, valid_to:),
  person_id ~ Int, company_id ~ Int, role ~ Str, valid_from ~ Str, valid_to ~ Str;

@Assert(EmployedAt, period: "∀ p c r f u, EmployedAt p c r f u → f < u");
@OrderBy(EmployedAt, "person_id", "valid_from");
EmployedAt(person_id:, company_id:, role:, valid_from:, valid_to:) distinct :-
  Employments(person_id:, company_id:, role:, valid_from:, valid_to:);

@Assert(CurrentEmployment, employed: "∀ p c r, CurrentEmployment p c r → ∃ f u, EmployedAt p c r f u");
@OrderBy(CurrentEmployment, "person_id");
CurrentEmployment(person_id:, company_id:, role:) distinct :-
  EmployedAt(person_id:, company_id:, role:, valid_from:, valid_to:),
  Today(date:),
  valid_from <= date, date < valid_to;
```

Node and edge patterns, temporal modeling, point-in-time queries and time-respecting traversals are covered in [Knowledge graphs](https://synalinks.github.io/synalog/knowledge-graphs/).

### Built-in functions

They give the same result on every engine (SQLite, which has no list or date type, returns those as text). Details are in [Built-in functions](https://synalinks.github.io/synalog/language/functions/).

<div align="center">

| Kind | Functions |
|---|---|
| **Text** | `++`, `Length`, `Upper`, `Lower`, `Trim`, `Ltrim`, `Rtrim`, `Substr` (from 1), `Strpos`, `StartsWith`, `EndsWith`, `Replace`, `Repeat`, `Reverse`, `Lpad`, `Rpad`, `Split`, `Join`, `Format` |
| **Text search** | `Like`, `ILike`, `RegexpContains`, `RegexpExtract`, `RegexpReplace` |
| **Text similarity** | `Levenshtein`, `JaroWinkler` |
| **Arithmetic** | `+`, `-`, `*`, `/`, `%`, `^`, `Abs`, `Sign`, `Floor`, `Ceil` (`Ceiling`), `Round`, `Trunc`, `Div`, `Mod`, `Pow`, `Sqrt`, `Exp`, `Ln` (`Log`), `Log10`, `Greatest`, `Least` |
| **Trigonometry** | `Sin`, `Cos`, `Tan`, `Asin`, `Acos`, `Atan`, `Atan2`, `Sinh`, `Cosh`, `Tanh`, `Asinh`, `Acosh`, `Atanh` |
| **Lists** | `Size`, `Element` (from 0), `ArrayConcat`, `Range`, `Sort`, `Unique`, `in` |
| **Dates** | `Date`, `DateAddDay`, `DateDiffDay`, and the predicates `Today(date:)` and `Now(timestamp:)` (see [Temporal data](#temporal-data)) |
| **Conversion** | `ToInt64`, `ToFloat64`, `ToString`, `Cast`, `TryCast` |
| **Nulls and conditions** | `IsNull`, `Coalesce`, `Ifnull`, `Nullif`, `If`, `Constraint` |
| **Running totals** | `CumulativeSum`, `CumulativeMin`, `CumulativeMax`, `WindowSum`, `WindowMin`, `WindowMax` |
| **Aggregation** | `+=`, `Sum`, `Min`, `Max`, `Avg`, `Count` (distinct values), `ExactCount`, `Countif`, `Median`, `Mode`, `Quantile`, `VarPop`, `VarSamp`, `StddevPop`, `StddevSamp`, `LogicalAnd`, `LogicalOr`, `AnyValue`, `List`, `Set`, `Array`, `StringAgg`, `ArgMin`, `ArgMax`, `ArgMinK`, `ArgMaxK` |
| **Constrained search** | `Clingo`, `ClingoFact`, `ExtractClingoCall`, `RenderClingoModel`, `ISum` |

</div>

A running total takes the value, the group and the order; a window also takes how many earlier rows it covers:

```python synalog
Daily(customer:, day:, amount:) :-
  daily(customer:, day:, amount:),
  customer ~ Str, day ~ Int, amount ~ Int;

@Assert(Running, window_within_total: "∀ c d s w, Running c d s w → w ≤ s");
@OrderBy(Running, "customer", "day");
Running(customer:, day:, so_far: CumulativeSum(amount, customer, day), last_7: WindowSum(amount, customer, day, 6)) :-
  Daily(customer:, day:, amount:);
```

## Supported engines

<div align="center">

| Engine | `engine` value | Notes |
|--------|----------------|-------|
| DuckDB | `duckdb` | Default engine |
| SQLite | `sqlite` | |
| PostgreSQL | `psql` | |
| BigQuery | `bigquery` | |
| Trino | `trino` | |
| Presto | `presto` | |
| Databricks | `databricks` | Double-quoted string literals |
| ClickHouse | `clickhouse` | 26.3 or later; a list is never null |
| MySQL | `mysql` | 8.4 or later; lists and records are JSON |

</div>

Each engine has its own SQL dialect for string literals, array syntax, GROUP BY style, record construction, regex matching, and standard library functions.

## Benchmark

The Rust core is benchmarked against the original Python Logica implementation on 28,614 programs from the compiler test suite, across 6 engines. Both run **in-process**: Synalog through the same PyO3 extension that `pip install synalog` ships, so the numbers measure exactly what a Python caller gets:

<div align="center">

| | Python Logica | Synalog (Rust) | Speedup |
|---|---|---|---|
| Parse | 230.5 s | 4.1 s | **52x** |
| Compile | 1117.7 s | 25.7 s | **51x** |
| Verify | n/a | 12.1 s | Rust-only |

</div>

<p align="center">
  <img src="https://raw.githubusercontent.com/synalinks/synalog/main/docs/benchmark/speedup_by_engine.png" alt="Synalog vs Python Logica: speedup by SQL engine" width="820">
</p>

Speedup is the geometric mean of per-program speedups (every program weighted equally). Parsing is uniformly ~52x faster; compilation ranges from ~38x (trino, presto) to ~102x (duckdb). Verification (safety, stratification, recursion and reserved-name checks) is a Synalog-specific pass with no standalone Python equivalent. Per-engine tables and methodology are on the [Benchmark](https://synalinks.github.io/synalog/benchmark/) page; reproduce with `python3 benchmark.py`.

## Verification

Unlike Logica, which lets the database raise errors at execution time, Synalog embeds a **formal verifier** that catches issues at compile time.

<div align="center">

| Check | What it detects |
|-------|-----------------|
| **Safety** | Head variables not bound in the body |
| **Safe negation** | Negated variables without a positive occurrence |
| **Safe aggregation** | Aggregated variables not bound outside the aggregate |
| **Stratification** | Negative recursion cycles |
| **Arity** | Predicates used with inconsistent argument counts |
| **Recursion** | Missing base cases, trivial loops, unbounded recursion without `@Recursive` |
| **Reserved names** | Rules that redefine a built-in library predicate (`Num`, `Str`, `ArgMin`, `Today`, `Now`, ...) |
| **Unsafe `SqlExpr`** | User rules that reach for the raw-SQL escape hatch |

</div>

The algorithms behind the stratification and recursion checks, the compiler's unfolding of mutual recursion, the order a compiled program's tables run in, the contradiction warning, pagination, the quoting of text into SQL and the `Cast` type-name check are proved correct with [Verus](https://github.com/verus-lang/verus). See [Verification](https://synalinks.github.io/synalog/verification/).

```python
errors, warnings = synalog.check(bad_source)
for e in errors:
    print(e)
# [ Error ] Verification: Unbound variable 'y' in head of rule: Test(x:, y:) :- Numbers(x:); give it a value in the body: ...
```

## Differences with Datalog and Logica

### Named attributes only

Synalog doesn't support positional attributes like Logica or Datalog: it only uses *named attributes*, which reduce agent mistakes. This feature is optional in Logica; we made it mandatory.

In Synalog, the compiled SQL uses actual column names, not `col{i}` format, making it compatible with existing database schemas.

### Pagination

Pagination is critical for AI agents with limited context windows. It also avoids loading large amounts of data into memory, enabling use on memory-constrained cloud infrastructure.

Synalog applies pagination at compile time via the `limit` and `offset` arguments of `compile()`. The limit is combined with the `@Limit` directive: `actual_limit = min(limit, @Limit)`.

### Compile-time verification

Synalog embeds a formal verifier that catches structural errors before any SQL is generated. This prevents agents from producing programs that parse correctly but fail at execution time, a common failure mode when working with SQL directly.

### Assertions, new in Synalog

Neither Datalog nor Logica has them. `@Assert` states, as a Lean proposition, what a predicate must satisfy, and Synalog proves it from the rules, or searches the data for counterexamples. The verifier catches a rule that is malformed; an assertion catches a rule that is well-formed but computes the wrong thing. See [Assertions](#assertions).

## Building from source

The project uses [maturin](https://www.maturin.rs/) to build the Python wheel from the Rust crate.

```bash
pip install maturin
maturin develop --release    # install into the active venv
maturin build --release      # produce a wheel in target/wheels/
```

Run the whole test suite, or one group of it (the end-to-end tests need Docker, the proofs need Verus, installed by `shell/install-verus.sh`):

```bash
shell/test.sh           # everything
shell/test.sh unit      # unit tests only
shell/test.sh golden    # parser, compiler, search and verifier tests, and the Verus proofs
shell/test.sh cli       # CLI tests
shell/test.sh e2e       # end-to-end tests against live SQL engines
```

See [Development](https://synalinks.github.io/synalog/development/) for the individual `cargo test` targets.

## Credits

Synalog is a fork of [**Logica**](https://logica.dev/), the logic programming language created by **Evgeny Skvortsov** and the Logica team at **Google LLC**. The parser, compiler, and type-inference engine were rewritten in Rust and the language was adapted for AI agents, but its core design, its syntax, and a large part of the algorithms originate from their work. Synalog would not exist without it: heartfelt thanks to the Logica authors.

- Logica: https://github.com/EvgSkv/logica
- Logica documentation: https://logica.dev/

Files derived from Logica carry an `// Original work: Copyright 2020 Google LLC` header and a note describing the modifications, as required by the Apache License 2.0.

## License

Synalog is licensed under the **Apache License, Version 2.0**: see [`LICENSE`](https://github.com/synalinks/synalog/blob/main/LICENSE) and [`NOTICE`](https://github.com/synalinks/synalog/blob/main/NOTICE).

- Original Logica work: Copyright 2020 Google LLC, licensed under Apache 2.0.
- Modifications and new code: Copyright 2025-2026 Yoan Sallami (Synalinks Team), licensed under Apache 2.0.
