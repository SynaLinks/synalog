# Verification

Unlike Logica, which lets the database raise errors at execution time, Synalog embeds a **formal verifier** that catches issues at compile time before any SQL is generated, and before anything touches a database.

This matters most for AI agents: it prevents producing programs that parse correctly but fail at execution time, a common failure mode when generating SQL directly.

## Checks

| Check | What it detects |
|-------|-----------------|
| **Safety** | Head variables not bound in the body, and variables only tested (`x > 2`, `!flag`, `Like(s, "a%")`) but never given a value, also inside braces (`Sum{y :- P(x:)}`) |
| **Safe negation** | Negated variables without a positive occurrence; a variable a negation binds and uses again (`~(A(id:, h:), h > 10)`) is the negation's own |
| **Safe aggregation** | Aggregated variables not bound outside the aggregate |
| **Stratification** | Negative recursion cycles |
| **Arity** | Predicates used with inconsistent argument counts, columns a predicate does not have (also inside a negation), a column named twice in a head, a built-in function given too few or too many arguments (`Range(3, 5)`) |
| **Recursion** | Missing base cases, trivial loops, unbounded recursion without `@Recursive` |
| **Reserved names** | Rules that redefine a built-in library predicate (`Num`, `Str`, `ArgMin`, `Today`, `Now`, ...), or a function named like a built-in one (`Upper(s) = ...`) |
| **Unsafe `SqlExpr`** | User rules that reach for the raw-SQL escape hatch, or read a table whose name is not one (`` `(SELECT 1)` ``) |
| **Unsafe `Cast` type** | A `Cast`/`TryCast` whose type name is not a plain type name (`TEXT`, `DECIMAL(38, 2)`, `ARRAY<INT64>`): the type is pasted into `CAST(… AS …)` unquoted, so anything else could inject SQL |
| **Types** | A [declared type](language/index.md#tables) that cannot be: of a variable the rule does not have, two of one variable, or a column's (`Int`, `Required(...)`) outside the rule that declares the table |
| **Ordering** | A file whose front matter names a predicate, without an `@OrderBy` for it |
| **Front matter** | A file with front matter but no `name`, or no `description` (or an empty one) |
| **Functors** | A functor naming a predicate that does not exist, or an argument the applied predicate does not depend on: `F := Count(Nope: Odd)` when `Count` never reads `Nope` |
| **Directives** | `@OrderBy`, `@Limit`, `@Recursive` or `@Ground` about a predicate the program does not define; an `@OrderBy` item that is not a column of the predicate; an `@Limit` that is not a whole number of rows; an `@Recursive` depth below 1; `@Ground` with `copy_to_file`: a program writes no file; `FlagValue("name")` of a flag no `@DefineFlag` defines |
| **Assertions** | An `@Assert` statement that does not parse or contradicts the program, an assertion stated twice |
| **Tables** | A database table read anywhere but in its declaration, the rule whose body is that table alone (`Orders(id:) :- orders(id:);`): `~orders(id:)`, or a join or a filter on `orders(...)`, is refused; the rest of the program reads the predicate that declares it |
| **Undefined function** | A call of a function neither defined in the program nor built in (`Substrr(s, 1, 2)`, or `upper(s)`: a lowercase name is a table, which a value does not read), with the closest name when one is near |
| **Aggregates** | An aggregate called where nothing aggregates: as a value (`Q(t: Sum(x))`) or in a condition (`x == Max(x)`); `ArgMaxK` or `ArgMinK` without the number of items to keep, `Quantile` without its fraction |
| **Disjunction inside** | A disjunction inside a negation `~(A \| B)` or a `combine`, which does not compile: its alternatives go in a predicate of their own |
| **Contradictions** (warning) | A rule whose comparisons can never all hold (`a < b, a >= b`; `x > 10, x < 5`; `k == 1, k == 2`), so it gives no row |

### Unsafe `SqlExpr`

`SqlExpr("...", {...})` injects a raw SQL string straight into the compiled query: unparsed, untyped, unverified and rarely portable across engines, defeating the guarantees Synalog exists to provide. It is reserved for the built-in library (which uses it for `ArgMin`/`ArgMax`/regex/...); user programs that call it are rejected, by the compiler as well as the verifier, so compiling without verifying is safe too:

```python
errors, warnings = synalog.check('''
  TenMinutesAgo(timestamp:) :-
    Now(timestamp: now),
    timestamp == SqlExpr("{t} - INTERVAL 10 MINUTE", {t: now});
''')
# errors: ["Unsafe SqlExpr in rule 'TenMinutesAgo': raw SQL bypasses verification and portability; write it with Synalog's functions and operators"]
```

The safe alternative is to express the logic in Synalog. For date/time math, stay on the string→int pipeline (`Substr` → `ToInt64` → `ToString`); see [temporal data](language/temporal.md#relative-dates-and-times).

### Unsafe `Cast` type

`Cast(expr, "TYPE")` and `TryCast(expr, "TYPE")` paste `TYPE` into the query as `CAST(expr AS TYPE)`, unquoted. A type name is accepted only when it is a string literal of type characters (letters, digits, `_`, spaces and balanced `()`, `<>`, `,`) — `TEXT`, `DECIMAL(38, 2)`, `ARRAY<INT64>`. Anything else (`Cast(1, "TEXT) AS x; DROP TABLE t; --")`, or a non-literal like `Cast(1, Upper("text"))`) is refused, by the compiler as well as the verifier. The accepted grammar is proved (see [Proved algorithms](#proved-algorithms)) to hold no character that could end the `CAST(...)` or start anything after it.

### Ordering

A file whose front matter names a predicate (`name: TopCustomers`) is about that predicate: it is what runs, and its results are read page by page. Without `@OrderBy`, rows come back in whatever order the engine picks, so the same page differs between runs. The named predicate must be ordered; the file's helpers need not be, and a program without front matter is not checked.

```python
errors, warnings = synalog.check('''---
name: TopCustomers
---
Spent(customer_id:, spent:) :- customer_id in Range(3), spent == 1;
TopCustomers(customer_id:) :- Spent(customer_id:);
''')
# errors: ['Missing @OrderBy for 'TopCustomers', the predicate this file is about: ... add @OrderBy(TopCustomers, "column"); before its rules']
```

### Text never becomes SQL

A program's text reaches SQL only as values or as checked names, so no string can add a statement or change one:

- every string (a fact, a pattern for `Like` or `search`, a `Format`) is a literal in the engine's own escapes; on Databricks and BigQuery, whose literals take backslash escapes, a quote of the value is written `\u0022`, so a literal holds no quote but its own two, and whatever splits a script into statements finds its end;
- on PostgreSQL, a string with a backslash is an `E'...'` literal, read the same whatever `standard_conforming_strings` says;
- names (predicates, columns, fields) are identifiers, quoted when they are keywords; `@OrderBy` takes columns, `@Limit` a number: anything else is refused;
- `Cast(expr, "TYPE")` pastes `TYPE` into the query unquoted; only a plain type name (`TEXT`, `DECIMAL(38, 2)`, `ARRAY<INT64>`) is accepted, nothing that could end the cast or add a statement;
- `SqlExpr`, raw SQL, is refused in a program, and so is a table name that is not one: a table the program reads is a dotted path of names, or one in backticks whose parts may hold any letter, spaces and ``-'&#@+%:()`` (`` `my-project.sales.Ventes (2024)` ``), each part quoted for the engine — never what could end the quoting (`"`, a backtick, `\`), make a path or a URL (`/`, `*`, `?`) or name a variable (`$`); on Databricks, where Spark reads `format.path` as a file (`text.secret`), a two-part name whose first part is a file format (`text`, `csv`, `json`, `parquet`, ...) is refused: such a table is named with its catalog;
- `${...}` in a string is text, also on Databricks, whose Spark substitutes `${var}` in a statement's text before parsing it (`${env:HOME}`): there a dollar in a string is written `\u0024`, and a name holds none; a flag is read with `FlagValue("name")`, which gives its value as a string;
- a program reaches no file, process or service: there is no `ReadFile`, `WriteFile` or `Intelligence`, no `copy_to_file`, and a table name opens none: once the files given to `execute` are loaded, its DuckDB session reads no file, installs no extension and takes no Python variable for a table (`secret.csv`, `"secret"."parquet"`), which DuckDB otherwise does (`tests/cli/test_file_access.py`);
- a program writes in `synalog_home` only, on every engine (on Trino and Presto, in a catalog of the same name: `synalog_home.synalog_home`): its tables (also when `@Ground` names one), and the types and sequence the PostgreSQL and DuckDB sessions need. There is no directive to write elsewhere (`@Dataset` and `@AttachDatabase` are not directives), so a program cannot create, drop or replace anything outside it.

Before a plan leaves the compiler, every statement of it is read again as the engine reads it, and the plan is refused unless they write in `synalog_home` only: a bug in the compiler that named a table elsewhere is a compile error (`synalog refused to return SQL that would write outside synalog_home`), never a statement sent to a database. The reading accepts the statements the compiler writes, and nothing else: a query, `SET` (not of a role or a password), `CREATE` or `DROP` of a table, type or sequence, `INSERT INTO`, the making of `synalog_home`, PostgreSQL's `DO` blocks of its setup, BigQuery's temporary JavaScript functions, which read and write no table, and SQLite's attaching of its in-memory `synalog_home`. It refuses any other statement (`UPDATE`, `DELETE`, `ALTER`, `GRANT`, `COPY`, `CALL`, dynamic SQL), a write inside a query (`SELECT ... INTO`, `WITH d AS (DELETE ...)`), a table stored elsewhere though named in `synalog_home` (`LOCATION`, a ClickHouse `ENGINE` but `Memory` and `MergeTree ORDER BY tuple()`), and text an engine might read otherwise than it does: an unclosed literal or comment, a comment nested in one, MySQL's `/*!` and `--` before no space, a `#`, Spark's `${`, BigQuery's raw and triple-quoted strings. Where it ends a string or a name, and the decision over what it reads, are proved (see [Proved algorithms](#proved-algorithms)); the reading of the statements between, `src/compiler/home_guard.rs`, is tested.

`tests/programs/injection` holds the attempts this is checked against, on every engine. The quoting of strings and identifiers is also proved (see [Proved algorithms](#proved-algorithms)): for any text, the engine's lexer reads it back exactly and ends the literal at its closing quote.

### Contradictions

A rule whose conditions contradict each other gives no row, which is almost always a reversed comparison or a wrong constant. The verifier reads the comparisons a rule always applies (`<`, `<=`, `>`, `>=`, `==`, `!=` between variables and constants) and warns when they can never all hold: a cycle through a strict comparison, two different constants made equal, or two values both forced equal and required to differ. A rule with a disjunction is reported only when every branch contradicts itself. Comparisons involving arithmetic or a function are left out, so a warning is always right, though some contradictions go unreported.

```python
errors, warnings = synalog.check('''V(x:) :- x in [1, 7, 12];
C(x:) :- V(x:), x > 10, x < 5;''')
# warnings: ['Contradictory conditions: x > 10, x < 5 can never all hold, so the rule gives no row: C(x:) :- V(x:), x > 10, x < 5']
```

### Front matter

Front matter is how a file says what it is: `name` is the predicate it is about — the one that runs — and `description` what that predicate's rows are, the words someone searches for to find it. A file that opens front matter must give both, as text: a missing, blank or non-text `name` or `description` is refused. The `name` must also be a predicate the file defines (a parse error otherwise) and orders (see [Ordering](#ordering)). A program without front matter is not checked.

```python
errors, warnings = synalog.check('''---
name: TopCustomers
---
@OrderBy(TopCustomers, "customer_id");
TopCustomers(customer_id:) :- customer_id in Range(3);
''')
# errors: ["The front matter has no description for 'TopCustomers': say what its rows are, in the words someone would search for (description: ...)"]
```

## Proved algorithms

The algorithms where a mistake would go unseen, in the verifier and in the compiler, are written in [Verus](https://github.com/verus-lang/verus): each algorithm carries a specification that Verus proves it meets, for every input:

| Algorithm | Proved |
|-----------|--------|
| **Reachability** | A predicate is marked as reaching another exactly when a chain of dependencies leads from one to the other |
| **Components** | Two predicates share a component exactly when each depends, through some chain, on the other |
| **Recursion** | A predicate is recursive exactly when a chain leads from it back to itself, that is when its component has another predicate or it calls itself |
| **Stratification** | The check finds a negative dependency `P -> ~Q` exactly when `Q` leads back to `P` |
| **Cut of a mutual recursion** | A predicate cuts the recursion exactly when no cycle is left among the others once it is removed |
| **Execution plan** | A program with `@Iteration` loops runs every table once, each after the tables it reads (a table of a semi-naive loop runs in that loop, with the rest of it), a table that reads an iteration after that iteration's loop, and a plain iteration's loop once, after all its tables |
| **Contradictions** | A rule reported as contradictory has no values satisfying its comparisons: the warning is never wrong |
| **Aggregates by another name** | A function is taken for an aggregate exactly when its value leads, through some chain of functions, to one |
| **Range restriction** | The variables reported as never given a value are exactly those the body does not bind |
| **Arity** | Two definitions of a predicate that disagree are found whenever there are any |
| **Undefined names, columns named twice** | A name is reported exactly when nothing provides it, a column exactly when it is repeated |
| **Statements in Lean's notation** | `∃!`, `∄`, `x ∈ {a, b}` and the others are rewritten into first-order logic with the same meaning, and no variable is captured |
| **Depth of a recursion** | The loop of an unrolled recursion repeats enough times to reach its depth, whatever it is, without overflow |
| **Convergence** | A semi-naive recursion ends when a step adds no row; one that keeps duplicates never does over a cycle, so a depth ends it |
| **Kinds of numbers** | A value that is one of two is a whole number only when both are, and may hold a NaN as soon as one may |
| **Pagination** | A page keeps exactly the rows asked for (`limit` rows after `offset`, no more than `@Limit`), whatever the numbers, and never writes one a `BIGINT` cannot hold |
| **Cast type** | A `Cast`/`TryCast` type name the validator accepts holds no character that could end the `CAST(...)` or start a statement after it, and closes each bracket with its own kind, so it stays inside the cast |
| **Writes in `synalog_home` only** | The statements of a plan are returned exactly when none is one the compiler never writes and every write names a table directly in `synalog_home` (`synalog_home.synalog_home` on Trino and Presto; PostgreSQL's session tables in `pg_temp`), every schema made being `synalog_home` itself: a name with a part too few or too many, or no name at all, is refused |
| **Templates** | The holes of a SQL template are filled in one pass: what fills one is copied as it is, never read as a hole, so a string holding `{1}` stays that string |
| **Indentation** | Indenting SQL adds spaces outside quotes only: a string keeps its line breaks |
| **Reading SQL back** | The check of where a plan writes ends each string and quoted name exactly where the engine does, so no statement hides in one |
| **Quoting** | A string or an identifier quoted for any engine is read back by the engine's lexer exactly, ending at its closing quote whatever SQL follows: doubled quotes (`'it''s'`), backslash escapes (BigQuery, Spark), PostgreSQL's `E'...'` read alike whatever `standard_conforming_strings` says; on BigQuery and Spark a string holds no quote but its own two, and on Spark no `$`; a text given to Clingo is read back by its lexer the same way |
| **Aggregates in a proof** | What a proof takes for granted of `Count=`, `Max=`, `Min=` and a sum holds of every group, whatever its rows, repeated or null |
| **Decimals in a proof** | A whole number compared with a decimal (`x > 1.5`) is replaced by a test of whole numbers that holds of the same ones |

The type inference's intersection of two types runs too often to convert its types for a proved version: Verus proves a reference intersection the greatest common refinement of two types (it refines both, every type refining both refines it, and when there is none no type refines both), and a test checks the type inference agrees with it on 20,000 random pairs of types (`cargo test --test type_intersection`).

What reads SQL's statements, what translates a program for Z3 and for Clingo, and each engine's functions are not proved: tests compare their results with those of the engines, on random programs too.

The proofs live in the `verified/` crate and run with the test suite (`cargo test --test verus_proofs`).

## Assertions

`@Assert` states what a predicate must satisfy, in first-order logic, and Synalog checks it against the data by searching for counterexamples:

```synalog
@Assert(Ancestor, transitive: "∀ x y z, Ancestor x y → Ancestor y z → Ancestor x z");
```

The verifier rejects an assertion that does not parse, applies a predicate to the wrong number of arguments, is stated twice, or would never be checked: it names a predicate that nothing defines or imports, or a database cannot answer it. Inside a connected project, `check()` also runs the assertions and reports each violated one as an error. See [Assertions](assertions.md).

## Usage

Verification runs through [`check()`](python-api.md#check):

```python
import synalog

bad_source = """
Test(x:, y:) :- Numbers(x:);
"""

errors, warnings = synalog.check(bad_source)
for e in errors:
    print(e)
# [ Error ] Verification: Unbound variable 'y' in head of rule: Test(x:, y:) :- Numbers(x:); give it a value in the body: read a column into it ('Numbers(y:)', or 'Numbers(column: y)'), or compute it ('y == ...').
```

`check()` returns the errors and the warnings as two lists. No error means the program is structurally valid and safe to compile; warnings do not make it invalid.

!!! tip "Check before you compile"
    In an agent loop, always run `check()` first and feed the error messages back to the model. The messages are written to be actionable: they name the predicate, the variable, and the violated rule.

## Complete example

An intentionally invalid program (an unbound head variable, an unbounded self-recursion and a reserved predicate name), and everything the verifier reports for it:

```synalog
--8<-- "docs/examples/verification.l"
```

??? example "Verifier output"

    ```text
    --8<-- "docs/examples/verification.log"
    ```
