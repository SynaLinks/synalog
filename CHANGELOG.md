# Changelog

What changes from one release of Synalog to the next, for someone deciding
whether to upgrade. How a release is numbered:
[Versioning](docs/development.md#versioning). Releases up to 2.9.0 are
described by their commits only.

Each pull request adds its lines under Unreleased; a release turns that
section into its own (`## 2.10.0 - 2026-12-14`), and its GitHub release
carries it.

## Unreleased

### Added

- Assertions about decimals, floats, division, remainders and powers are proved, in a recursion too: a share is at most 1, a discounted price is at most the price, `n % 10` is below 10. `+`, `-`, `*` and `Sum=` of columns declared `Decimal(p, s)` are exact in a proof; of a quotient, and of what is computed in floats, it knows the sign and bounds ([what a proof follows](docs/assertions.md#proving-assertions)). About a column of floats, `verify` first looks in the data for a NaN, an infinity, or a number so large or small that a result may be infinite.
- On SQLite, `verify` checks that a column declared `Decimal(p, s)` holds numbers of so many digits. It said that it could not compare them.
- Assertions about recursive predicates are proved, by induction on the steps of the recursion: what the first step gives and no step breaks holds at any depth. Assertions about the same recursion are proved together, and what reads a recursion is proved from them. `verify` no longer runs those on the data.
- `synalog load data/*.csv` loads the data files of a project (csv, tsv, json, jsonl, ndjson, parquet) as tables of its own database, a DuckDB or SQLite file at its root, once: every command then reads it, and warns when a file was modified since. A project can be connected to such a file it already has, `synalog connect duckdb path=mine.duckdb` (docs/cli.md).
- `synalog init` makes a `utils/` folder, for the functions that the other files share.
- Declared types: `Orders(id:, amount:) :- orders(id:, amount:), id ~ Required(Int), amount ~ Decimal(12, 2);` says what a table's columns hold (`Num`, `Int`, `Float`, `Decimal(p, s)`, `Str`, `Bool`, `Time`, lists, records), and a column used as another type is refused when compiling. They are optional and filter no row. `x ~ Num`, inherited from Logica, was parsed but had no effect, and `check` refused it as a table named `~` (docs/language/index.md#tables).
- `synalog discover` declares the types of the columns it reads, from the database's schema. Discovering a project again adds the types to its tables, so a rule that uses a column as another type is then refused.
- `synalog verify` compares the declared types with the database's, and fails on one that does not match, or on a `Required` column with nulls (docs/cli.md).
- Proofs: `synalog program.l verify` says which assertions hold whatever the data, by the rules alone or given other assertions, which only the data can confirm (`✓ Revenue.positive proved`), and does not run those on the data. `synalog.verify` does the same in Python, on a connection of the caller's too, with a result per assertion and why it is not proved; `synalog.prove` looks for one proof, without a database. Every engine has them. Z3 is part of the package: nothing else to install. On macOS the package now needs version 13.3 or later ([Proving assertions](docs/assertions.md#proving-assertions)).
- `Clingo(predicates, facts)`, Logica's: the models of the rules marked `couldbe`, `cantbe` and `shouldbe`, on every engine, with `ClingoFact`, `ExtractClingoCall`, `RenderClingoModel` and `ISum` ([Constrained search](docs/language/constrained-search.md)). Clingo is part of the package: nothing else to install. The other engines get the models with the query: they run each call once, not per row, nor in a recursion. A predicate whose rule calls `Clingo` needs `@ConstrainedSearch(P, models_limit: 100)`, with `time_limit:` in seconds if wanted, in place of the settings Logica reads from `@Engine`. These names are now reserved. Building Synalog from source needs CMake and a C++ compiler.

### Removed

- `synalog print` and the interactive session (`synalog` alone, which shows the help now): `synalog.compile` in Python gives the SQL.
- The WebAssembly build (the crate's `wasm` feature) and the in-browser playground of the documentation, its only user.
- `@Recursive(P, -1)`, until nothing changes: a recursion without a depth may never end (`N(x: y + 1) distinct :- N(x: y);` ran forever), so `check` refuses it, and so does compiling or running the program. Give a depth above any the data needs, `@Recursive(P, 1000)`: a run still stops as soon as a step changes nothing, except a recursive query (`WITH RECURSIVE`) over a cycle in the data, which goes on to its depth (docs/language/recursion.md#safety). Any other depth that is not a whole number of steps, 1 or more, is now refused when compiling too, not by `check` only.

### Changed

- `synalog introspect` is now `synalog discover`, and the module `synalog.introspect` is `synalog.discover`. The old command answers with the new name.
- `--load` is refused in a project, whose files `synalog load` loads once. It still loads files in memory for a program outside one, on SQLite parquet too.
- **Breaking:** the project file is `synalog.toml`, no longer `layer.toml`. A `layer.toml` is an error that says to rename it: ignored, its project would run without its database.
- `compile`, `compile_many`, `compile_all`, `search`, `counterexamples` and `counterexamples_all` ask the project's database for the types of the columns the program reads, as `execute` does, so they give the SQL it runs. They compiled without them, for duckdb unless told otherwise: the engine is now the project's by default. A database that cannot be reached is an error; `types={}` compiles without it.
- An assertion that would never be checked is an error, not a warning or silence, so that whoever wrote it, a person or an agent, has to fix it: one naming a predicate that nothing defines or imports (a misspelled name, a missing import), one written before its predicate (it stays `pending` until the predicate is defined, and the program is invalid until then), and one whose statement cannot be checked against a database (`∀ x, x > 0`). A function called as in a rule is refused with the notation statements use: `Abs(x)` is written `|x|`. Every error about an assertion now says how to fix it.
- The other errors of the verifier that only stated the problem say how to fix it too: an unbound variable, an arity mismatch, an unknown column, a reserved name, a directive, a functor, a front matter name. So do the errors of the command line, the project file and the files to load (`synalog run p.l V` is answered with the order to write), and the syntax and compile errors a program can cause: `Could not parse proposition` shows the forms a condition takes, and `and` between conditions is answered with `,` (it was `&&`, which holds inside a value only). One about a predicate that does not exist is worded as everywhere else, with the closest name: `@OrderBy(Zed): undefined predicate 'Zed': ...`.
- `check` refuses a lowercase function in a value (`upper(s)`, `foo(x)`), which it let through as a table for the database to refuse, and suggests the built-in it stands for.
- `check` and the compiler refuse a built-in function given too few or too many arguments, and say which it takes. The extra ones were ignored without a word: `Range(3, 5)` ran as `Range(3)`, `Div(7, 2, 9)` as `Div(7, 2)`. `Log` takes one argument on every engine: SQLite alone took a base.
- A list of values of two types, `[1, "a"]` or `[[1], ["a"]]`, is refused when compiling, as a type error: only its first value was looked at, and some engines refused it, others not.

### Fixed

- Arithmetic gives the same result on every engine where it did not:
  - On SQLite, the remainder of decimals was that of floats: `0.30 % 0.10` gave 0.0999…, and now 0. `+`, `-`, `*` and `Sum=` of decimals and floats are computed in floats, also of whole values, which SQLite stores as integers.
  - On SQLite, `^` past the largest float was the error `string or blob too big`. It is infinity, as its `*` gives.
  - On PostgreSQL and BigQuery, `^` of decimals gave a decimal. It is a float, as elsewhere.
  - On ClickHouse, the remainder of a decimal by a number with other digits was wrong: `7.50 % 2` gave 0, and now 1.5.
  - On ClickHouse, a product or a `Sum=` of decimals past 38 digits wrapped around to a wrong number. It is now an error, as on other engines.
  - On Databricks, `/` and `Avg=` of decimals gave a rounded decimal: 0 for a very small quotient. They are now floats.
  - The remainder of the least 64-bit integer by -1 was an error on ClickHouse and -1 on SQLite. It is 0.
  - On Trino and Presto, `Avg=` of decimals was rounded to their digits: 0.17 for 0.10, 0.20 and 0.20. It is now a float, 0.1667.
- **Security:** a string of a program that held `{0}`, `{1}`, ... could become SQL: `Replace("{1}", " || (SELECT ...) || ", "x")` read a table the program did not name, and `check` said nothing. It could not write outside `synalog_home`. The same strings also gave wrong values (`x in ["{1}"]`) or a syntax error. Every version up to 3.0.0 has it.
- A string keeps its line breaks as they are: in a nested rule spaces were added after them, so its length, and whether it equals another, were wrong.
- A whole-number step past 64 bits is an error on SQLite and ClickHouse inside a calculation in floats too: `(a * b) * 0.5` went on with a wrong value.
- Lists and records on SQLite: `[1] in [[1], [2]]` was always false, and `[1]` and `[1.0]` were two values in `==`, `is`, `distinct`, joins, negations and `Count=`.
- A boolean is 1 or 0 in `ToInt64`, `ToFloat64`, and `Cast` or `TryCast` to a number, and `true` or `false` as a text, on every engine: `ToInt64(true)` was an error on DuckDB, `TryCast(true, "INTEGER")` null there, `Cast(true, "TEXT")` was `1` on SQLite.
- A `Cast` type whose brackets do not match by kind (`"INT <) , 5 AS b, (3>"`) is refused.
- Compiling a disjunction inside an aggregate says what `check` says, not a name of the compiler's own.
- A variable that takes its value with `in` from a list that reads it is refused (`x in List{x + 1 :- x in l}`: the name in the braces is the same variable), and is a filter where it has a value already (`P(x:), x in [x, 2]`): one or the other failed on DuckDB and gave no row on SQLite. `check` now looks inside braces, as compiling did, and errors have the names of the program.
- `Div`, `Floor`, `Ceil`, `Round` and `Trunc` of whole numbers keep every digit: past 2^53, `Div(9007199254740993, 3)` was one off on every engine.
- A column named `nothing` or `index` on SQLite, `copy`, `detach`, `revoke` or `truncate` on every engine, `hash` or `new` on BigQuery, and a predicate named `Show`, `Similar`, `Pivot` or `Merge`, work. A relation named like a condition (`Like`) is refused by `check`.
- `Sort`, `Unique` and `in` of a null list are null on SQLite and PostgreSQL, `Join` of nulls alone is an empty text on DuckDB, `Join` takes a column as its separator on MySQL, `Replace` by a null is null on SQLite, `Levenshtein` and `JaroWinkler` take a value computed in braces on DuckDB, and `[1] in [[1.0], [2]]` is true on ClickHouse.
- `Cast` and `TryCast` to `TEXT`, `INT64` or `FLOAT64` work on Trino, Presto and Databricks, and to `VARCHAR` or `DOUBLE` on BigQuery.
- Numbers given to Clingo as facts are compared, added and joined as numbers: `w * 2 > 10` was ignored. Values whose type the rules do not tell are not ordered without `~ Int` or `~ Str`.
- An empty table gives Clingo no fact, and its models, on every engine. A fact with a missing, extra or null value is an error, and so is a value Clingo cannot compute (a division by 0), and a rule it cannot read that facts hid.
- The `Max` or `Min` of no rows is neither less nor greater than anything in a Clingo search. `time_limit` covers the listing of the rows before it, and a search that fails takes it once.
- `verify` said `proved` of an assertion that texts of a case-insensitive column violate: what compares texts, or values of a type it does not know, is run on the data. When a proof follows only part of an aggregate or of `ToInt64`, `detail` says that the counterexample may not exist.
- `verify` refuses a limit below 1 (`-1` said that a violated assertion holds), `seconds` Z3 cannot count, and a text given as `predicates`. A text with a NUL no longer stops it, a table that cannot be read leaves the other results, and two assertions about stored predicates work on SQLite.
- `verify` reads the types of tables in backticks, of SQLite views, and of one table name in two schemas. `++=` and Clingo work on a connection of the caller's ([verify](docs/python-api.md#verify)); `loads` with `open_session` is an error.
- The same comparison in two rules of a predicate is typed in both.
- `synalog load` no longer replaces a table whose name differs by case only.
- A csv has the same values on SQLite as on DuckDB: `01234` and `1_000` stay text. Lines that do not agree, and values SQLite cannot hold, are errors.
- `synalog discover` reads the whole of a type (`INTEGER[3]` is no `Int`), and writes files that run for tables with capitals, spaces, other letters, a leading digit or a reserved name, never two tables in one file.
- `synalog connect clear` keeps the other lines of `.env`.
- Presto: a `distinct` or an aggregation ran forever when a condition set one key to the value another was computed to be (`P(x:, y: 0) distinct :- T(x:), x == 0;`): Presto's optimizer never ended on it. The keys are computed in a subquery there.
- Databricks: `ArgMax=` and `ArgMin=` over no rows are null, as on the other engines, not an error.
- `synalog discover` keeps the columns whose names need quoting, such as `Order ID`, which it left out: the table's file reads them in backticks, ``Orders(order_id:) :- orders(`Order ID`: order_id);``. Two columns are never read into one variable.
- `x in l` with a null means the same on every engine, as on DuckDB: a null in the list is no element, so `!(1 in [2, null])` holds (PostgreSQL, Trino, Presto and Databricks gave no row), and a null `x` gives null (SQLite and ClickHouse said true or false). BigQuery is unchanged.
- A NaN is equal to itself and greater than every number on ClickHouse and Trino too, as on the other engines, in columns of floats: declared `Float`, computed (`ToFloat64(x)`), or, for a program that runs, said to be by the database, whose types `run`, `verify`, `check` and `execute` look up there. It was in no comparison and no join, `Max=`, `Median=`, `Greatest` and the window functions left it out, `ArgMax=` depended on the order of the rows, and `ToString` failed. A filter on such a column reads all of its rows on ClickHouse, whose index does not say where a NaN is; other columns are compared as before. `compile` sees no database: declare the columns, or give `plan` their `types`.
- Of the items of a list that have the same score, `ArgMax{…}` takes the greatest and `ArgMin{…}` the least, as over rows: ClickHouse, Trino, Presto and Databricks took the first.
- MySQL: `ArgMax=`, `ArgMin=`, `ArgMaxK`, `ArgMinK` and `Array=` whose score is a constant (`ArgMax= i -> 1`) were in the order of the items, not of the score.
- The type of what `ArgMax`, `ArgMin`, `Min`, `Max`, `Mode`, `Array`, `Sort`, `Unique`, `List`, `Set` and `Element` give is known, of rows and in `{…}`: `ToString` of a number picked is the same text on every engine (`1`, where some gave `1.0`), and on MySQL a text picked has no quotes.
- `Sort`, `Unique` and `Set` give their values in order, a null last, on every engine: MySQL ordered fractions wrong, SQLite put nulls first, `Set` had no order on SQLite, Trino, Presto and Databricks, and a null was left out by `Unique` on DuckDB, ClickHouse and MySQL, by `Set` on ClickHouse and by `Sort` on MySQL.
- Lists of lists work on PostgreSQL: they were arrays of two dimensions, which refused lists of different lengths, counted every number in `Size`, and failed in `List=`, `Set=`, `ArgMin=` and `in`. A list in a list is `jsonb` there. A table's column of several dimensions (`int[][]`) is read as a list of lists when it is declared (`x ~ [[Int]]`), read as one (`y in x, z in y`), or, for a program that runs, when the database says so; `discover` writes its type `[[Int]]`, not `[Int]`.
- `discover` writes the types of records, of lists of them and of PostgreSQL's own (`CREATE TYPE ... AS`): `home ~ {zip: Str, at: {lat: Float}}`, and `verify` compares them field by field. `{a: Int, ...}` is the type of a record that has other fields: those `discover` has no type for (a JSON), or whose name is none here.
- Whole numbers and floats go together on ClickHouse in `Coalesce`, `if`, `Greatest`, `Least`, a list, `ArrayConcat` and the rules of a predicate: it has no type for both, and refused to group, sum or compare them. A column must be known to be a float: declared `Float`, or, for a program that runs, said to be by the database.
- On ClickHouse, `Abs`, `Count`, `Countif`, `Size`, `Length` and `Strpos` give signed integers, as elsewhere: unsigned, they could not be grouped or compared with another integer. The `Abs` of the least 64-bit integer is an overflow.
- `ToInt64` and `ToFloat64` of a text are the number it writes on every engine: spaces around it do not count, and `ToInt64` rounds a fraction half away from zero, as of a number (`"1.5"` is 2). A text that writes none (`"abc"`, an empty one) is an error everywhere: it was 0 on SQLite and MySQL, null on ClickHouse. When a program runs, the type of a column no rule declares is the database's; a program compiled in Python without a database declares it (`s ~ Str`).
- `TryCast` works on every engine, with one result: it was not SQL on BigQuery, ClickHouse, MySQL, PostgreSQL and SQLite. It is null of a text that writes no value of the type, and an integer is read as `ToInt64` reads it (`TryCast("1.5", "BIGINT")` is 2). On PostgreSQL, a type that is no number nor text needs version 16.
- Unsigned columns of ClickHouse, MySQL and DuckDB are read as signed integers when a program runs, as every integer of Synalog: `u - 5` was an error or not depending on the engine, and ClickHouse could not group one with another integer. A value past 2^63 is an error. Those in lists and records too. `discover` declares them `Int`.
- On Databricks, a predicate that aggregates with no key has its one row over no rows too: Spark left it out of `~P()`, `Max= 1` and `distinct` of a predicate reading it.
- Lists and records are equal and in order by what they hold, a null in them being equal to a null and the greatest, on every engine: in `==`, joins, `Max=`, `ArgMax=`, `Set`, `Sort`, `Unique` and `@OrderBy`. Trino and Presto refused to compare those that hold a null, and joined none; MySQL ordered lists by their length; SQLite as text; PostgreSQL and ClickHouse had no `Max=` of records. BigQuery orders them by their JSON text.
- A record's fields are written by name on every engine, not in the order of the program: `{b: 2, a: 1}` is `{a: 1, b: 2}` on SQLite too, and comes back with `a` first.
- On SQLite, `ArrayConcat`, `Set` and `ArgMinK` give a list equal to the same list written out: its JSON had spaces.
- On Presto, `ArgMax{…}` and `Max{…}` of a list of nulls alone are null: they failed.
- `ArgMax=` and `ArgMin=` on DuckDB and ClickHouse pick the item of the best row also when it is null, and one when every score is null, as on the other engines.
- -0.0 is 0.0 in joins, negations, groups and `Count=` on ClickHouse, in `Mode=` on ClickHouse and MySQL, and in `Set=` and `Unique` on ClickHouse, Databricks and MySQL, which took them for two values. Like a NaN, in the columns known to be floats.
- ClickHouse: a negation tied to a computed value (`~T(i: i + 1, x:)`) was never true.
- Databricks: `Floor`, `Ceil` and `Trunc` of a NaN gave 0, and of a float past 64 bits the largest integer; `ArgMin=`, `ArgMinK` and `Array=` took a null score for the least, where the other engines put it last.
- `ToString` of a NaN or an infinity is `NaN`, `Infinity` or `-Infinity`, and `Sign` of a NaN a NaN, on every engine that has them.
- A whole number in a record keeps all its digits on ClickHouse, MySQL, Presto and Trino, where it is known to be one: past 2^53 it was rounded.
- MySQL: a whole number read out of a list keeps all its digits, where it is known to be one (a declared `[Int]`, a list written out): past 2^53 it was rounded.
- An integer past 64 bits is an error on every engine, or exact in a larger type, never a wrong number. ClickHouse wrapped around (the sum of two positive integers could be negative) and SQLite went on with floats: the SQL of a calculation, and of a sum on ClickHouse, now checks for it. Such a query takes longer: about twice as long for one that only computes, 5% for a sum. On Databricks a connection sets `ANSI_MODE`, the default but for older accounts.
- Databricks: an element past the end of a list is null, as on the other engines, not an error under `ANSI_MODE`. It needs Spark 3.3 or later.
- The type of a value is known through the records and lists it is put in, an ordered list (`Array=`) and the parts of a `Split` included. PostgreSQL, Trino, Presto, Databricks and ClickHouse refused a program reading a list of records out of an ordered list; on MySQL, `Element` of an ordered list gave the JSON of a text (`"tea"`, quoted) or of a number rather than the value.
- A function of the library that the engine does not have (`UniqueNumber()` on PostgreSQL) is an error when compiling. It was read as a table of that name, for the database to refuse.
- MySQL: a recursion deeper than 1000 steps over a cycle in the data runs to its depth. MySQL stopped it with an error ("Recursive query aborted after 1001 iterations"): a program with a recursive query now sets `cte_max_recursion_depth` to its maximum in its preamble, its declared depth ending the query.
- ClickHouse: a sum or a count per row (`Sum{ v :- P(k:, v:) }`) was too large when several rows had the same key and the key could be null, had another integer type, or was compared by `<=`. A subquery tied to its row by two equalities (`P(a: k, b: g, v:)`) could forget one of them, and one that compares a null of its row by `is` found nothing. The same over a join, in an aggregate or in `@OrderBy` was refused, and works.
- PostgreSQL: `is` against a column of nulls only was a type error.
- Python 3.10, which has DuckDB 1: a csv's whole numbers past 64 bits lost their digits, and a time with a zone could not be read (`pytz` is now installed there).
- PostgreSQL: of two runs that wrote the same grounded table, or needed the same new record type, for the first time at once, one failed with `duplicate key value`. They take turns.
- ClickHouse: a decimal divided was cut to its scale (`10.25 / 2` gave 5.12).
- BigQuery: a null, an empty list, or a record holding one, written beside a text, a list or a record was refused (`STRUCT(null)` is a whole number's there); so were lists of whole numbers beside lists of floats, `%` of a fraction, a comparison with a null written out, `Mode=`, a text with a line break, and grouping by a list. Lists compare with `==`, and lists and records are ordered by what they hold, as on the other engines (`[2]` before `[10]`).
- BigQuery: `synalog search` failed on every predicate (`REGEXP_LIKE` does not exist there). A null came first in `Sort`, `Unique` and `Set`, and made `!(x in [1, null])` null; a NaN equalled nothing and came first; a window per fraction was refused; `TryCast(x, "INTEGER")` kept numbers past 32 bits; a decimal divided kept 9 digits; `Join` of nulls alone was refused; the types of stored columns were not read. All are as on the other engines.
- SQLite, MySQL, Databricks, BigQuery: in the order of a window (`CumulativeSum(x, group, t)`), a row with a null came first; it comes last, as on the other engines and as with `@OrderBy`.
- ClickHouse: `@OrderBy(P, "x desc")` put a NaN after the numbers; it is the greatest, as elsewhere.
- BigQuery: lists of lists work (an inner list is held in a record, `{synalog_l: [1, 2]}`, in the SQL and in the tables it writes; `synalog run` gives the list).
- ClickHouse: a list collected from a number column of a table the program does not declare was read as a list of texts when its elements were.
- Two files of the same name in two folders can be imported together (`import north.sales.P; import south.sales.S;`).
- An error about several variables or predicates names the same one at every run.
- A null list is null on ClickHouse, as on the other engines, and not an empty list: its `Size` is null, `l is null` holds, and a `List` of no rows is null.
- An empty list or one of nulls (`[]`, `[null]`) goes with any other list on every engine: in `if`, `Coalesce`, `==`, `is`, `in`, `ArrayConcat`, the rules of a predicate and the fields of a record. PostgreSQL, Trino, Presto, Databricks and ClickHouse refused some of them, whose type they did not know.
- `ArrayConcat` with a null list is null on DuckDB and PostgreSQL too, which took it for an empty one.
- An aggregate per row may read its row anywhere (`combine += a :- T(v: a), a > b`, inside another, in `@OrderBy`, in an aggregate) on ClickHouse, Trino, Presto and Databricks, which refused it or, ClickHouse, could count rows twice.
- Databricks: an aggregate per row (`Sum{ v :- V(k:, v:) }`, `Max{ x :- x in l }`) of a table that several rules define stopped on Spark with "key not found".
- BigQuery: `Set`, `Sort` and `Unique` of records of a table whose columns are not declared took two that differ by a field the program does not name for one.
- BigQuery: `ToString` of a NaN is `NaN`, where the query failed.
- `in`: a null sought in a list that is empty or holds nulls alone gives null on every engine, where it was false on PostgreSQL and DuckDB. So does a null list or record sought in a list on BigQuery. On ClickHouse, a list of whole numbers can be sought among lists of floats, and the other way round.
- PostgreSQL: a rule can read the elements of `[null]` as numbers.
- DuckDB before 2.0 (the last for Python 3.10): a list or a record of whole numbers is no longer equal to a constant one of floats near them, as `[2]` was to `[2.5]`.
- BigQuery: a null list is null in the rows and the tables, where it was an empty list. One that may be null is in a record there, `{synalog_l: [1, 2]}`, null with it.
- BigQuery: a list that holds a null is returned and stored, where the query failed. One that may hold a null is an array of records there, `{synalog_v: 1}`: `synalog … run` gives the list, your own client the records.
- `ToString` of an infinity is `Infinity` or `-Infinity` on every engine: BigQuery and SQLite wrote `inf`.
- BigQuery: assertions are proved, as on the other engines. The end-to-end tests run there too, on an emulator (docs/engines.md).
- An aggregate per row of its row's values alone (`Max{ g :- P(f:), f >= g }`) is one per row on MySQL, which gave one row for the whole query, and on BigQuery.
- `T(k:, ..r)`, every column of `T` but `k`, and a column of it, `r.x`, work on every engine: the SQL was BigQuery's. Of a table whose columns are not declared, DuckDB, Databricks, ClickHouse and BigQuery only.
- A whole number compared with a NaN on Presto, and a list with a written one that holds a null on Trino, no longer stop the query.

## 3.1.0 - 2026-12-23

### Added

- `Mode= x`: the most frequent value, the least of those as frequent, nulls left out; and `Quantile`, the quantile of a fraction from 0 to 1, exact (linear between the two values around it, as `PERCENTILE_CONT`), named with its fraction like `ArgMaxK` with its count: `P90(x) = Quantile(x, 0.9);` then `p90? P90= x`. A fraction out of 0 to 1, or not a literal, is refused at compile time. On every engine; SQLite from 3.44.
- `Levenshtein(a, b)`, the edit distance, and `JaroWinkler(a, b)`, the Jaro-Winkler similarity, between two texts, over characters, the same on every engine (docs/language/functions.md). DuckDB's `levenshtein` and `jaro_winkler_similarity` and ClickHouse's `jaroWinklerSimilarity` count bytes, ClickHouse's also halves the transpositions without rounding down: where an engine has no function that agrees, the compiler writes it out; on BigQuery, as temporary JavaScript functions, declared in each statement that calls them. On MySQL, a program calling either sets `cte_max_recursion_depth` to its maximum in its preamble, so that a recursion runs as many steps as its texts need.

### Changed

- `@Engine` is deprecated, and will be removed in the next major release: the engine is passed to the call that compiles or runs the program (`engine=` in Python, `--engine` on the command line, the engine argument in wasm), so the same source runs on every engine. Until then a program that has one runs as before: it names the engine of a call given none, before the project's, and its `motherduck` and `threads` options apply. `check` and the command line warn of it (`@Engine is deprecated ...`), and the documentation no longer shows it.
- `synalog print` without `--engine` compiles for the engine `run` would use (a deprecated `@Engine`'s, else the project's, else duckdb). It took the project's engine before a program's `@Engine`, so it could print another dialect's SQL than the one `run` ran.

### Fixed

- MySQL: a recursion with several recursive rules, each reading it once, is one recursive query (`WITH RECURSIVE`), as on DuckDB and SQLite. It was written out step by step, and MySQL refused the compiled script of one with two rules at the default depth ("Common table expression expansion exceeded an implementation limit").
- `ArgMax=`, `ArgMin=`, `ArgMaxK` and `ArgMinK` break a tie of scores by the item, on every engine: `ArgMax=` gives the greatest of the tied items, `ArgMin=` the least. Which one came back changed from run to run.
- Two functors substituting the same predicate share the copy of a predicate both depend on (`A := F(T: U); B := G(T: U);`, `F` and `G` reading a predicate built from `T`). The copy was defined once per functor: a distinct or aggregating one was refused ("multiple rules are not currently supported"), another gave each of its rows once per functor.
- A rule that aggregates can group by a `combine` of its body (`R(t:, n? += 1) distinct :- C(c:), t == (combine += a :- O(c:, a:))`): the combine is computed first, and its rows grouped by it after. DuckDB and PostgreSQL refused the `GROUP BY` of a combine translated a second time, Databricks and ClickHouse any `GROUP BY` of a correlated subquery.
- A table the program reads but does not define, named after an SQL keyword (`case`, `order`), is quoted in `FROM`: it was written bare, and the query did not parse (`syntax error at or near "case"`).
- A minus before a call negates it: `y == -Log(x)` was read as a call of a table named `-Log`.

## 3.0.0 - 2026-12-10

### Breaking

- Every built-in runs on every engine, with the same result; those that cannot are removed. 198 functions inherited from BigQuery's catalog compiled on every engine to SQL only BigQuery has. Removed, with what to use instead:
  - kept elsewhere under another name: `ArrayAgg` (`List=`), `ArrayConcatAgg` (`++=`), `ArrayLength` (`Size`), `ArrayToString` (`Join`), `CharLength` (`Length`), `RegexpMatch` (`RegexpContains`), `ApproxCountDistinct` (`Count=`), `SafeDivide` (`/`, null for a zero divisor), `CurrentDate`/`CurrentTimestamp` (`Today`/`Now`), `Concat` (`ArrayConcat`);
  - dates and times as BigQuery types (`Date*`, `Datetime*`, `Time*`, `Timestamp*`, `Unix*`, `Parse*`, `Format*`): dates are ISO text, with `DateAddDay`, `DateDiffDay`, `Substr` and `ToString` (docs/language/temporal.md);
  - no syntax reaches them: window functions (`Rank`, `RowNumber`, `Lag`, `Lead`, `Ntile`, …; `Cumulative*` and `Window*` remain) and two-argument aggregates (`Corr`, `CovarPop`, `CovarSamp`);
  - BigQuery only: geography (`St*`), networks (`Net*`), keysets and AEAD encryption (`Keys*`, `Aead*`), HyperLogLog (`Hll*`), approximate quantiles and tops, protocol buffers, `BitCast*`, `CodePoints*`, `FarmFingerprint`, `Safe*` arithmetic, hashes and base64 (SQLite has none), `GenerateUuid`, `Rand`, `RangeOf`, `TimestampAddDays`, `ToUInt64`, and the bitwise aggregates.

### Added

- Assertions take the rest of Lean's first-order notation: `∃!` (exactly one), `∄`, binder predicates (`∀ x > 0, F`, `∃ x ∈ P, F`), membership (`x ∈ P`, `(x, y) ∈ R`, `x ∈ {a, b}`, `∉`), `True`/`False`, `true`/`false`, `&&`/`||`/`!`, `%`, `^`, `|x|`, `⌊x⌋`, `⌈x⌉`, `√x`, `max`, `min`, `Real.exp`, `Real.log`, `if c then a else b`, bounded sums (`∑ x ∈ P, t`), scientific literals (`1e-9`), coercions `↑x` and ascriptions `(x : ℝ)`. Each rewrite into first-order logic is proved in Verus to mean what Lean means (`verified/src/notation.rs`). `∏` is refused with its reason: Synalog has no product aggregate.
- `VarPop=`, `VarSamp=`, `StddevPop=`, `StddevSamp=` on SQLite; `Sinh`, `Cosh`, `Tanh`, `Asinh`, `Acosh`, `Atanh` on MySQL, ClickHouse, Trino and Presto; `Countif=`, `LogicalAnd=`, `LogicalOr=` everywhere.

### Fixed

- `ILike`, `Median=` (exact on every engine, SQLite from 3.44: ClickHouse's `median` approximated, MySQL, Trino and Presto had none), `DateAddDay` and `DateDiffDay` (an ISO date; DuckDB had SQLite's SQL), `Sort` and `Unique` (DuckDB, ClickHouse, Trino, Presto, Databricks; MySQL refused them and sorted `Unique` as text), `SomeValue=` on SQLite, a sample's variance of one value on ClickHouse (null, not NaN), and a window over a constant partition on MySQL (`CumulativeSum(x, 1, t)`).
- A test runs every built-in on every engine (`test_every_builtin_runs_in_a_program`).
- A built-in's argument of the wrong type is refused at compile time instead of by the database at run time: arithmetic (`-`, `*`, `/`, `%`, `^`) and math functions (`Round`, `Sqrt`, …), numeric aggregates (`+=`, `Avg`, `Median`, …), text functions (`Upper`, `Substr`, `Replace`, `Like`, `Lpad`, …) and logic (`&&`, `||`, `!`). A function that takes more than one type (`Length`, `Max`, `Coalesce`, `++=`, `StringAgg`) is left free.
- Types are inferred inside a negation (`~P(x)`) and an aggregate's body (`Count{…}`), as they are elsewhere in a rule, and an aggregate's value is its aggregate's type (`n = Count{…}` is a number): a variable a negated predicate takes in a column of another type is refused at compile time, as the positive predicate was, instead of failing at run time (comparing a number with text, which every engine but SQLite and MySQL refuses). So is an assertion whose `∃` applies a predicate to arguments in the wrong columns, explained with what each variable stands for.
- A rule that does not compile because a variable is never given a value fails with the verifier's reason, in the rule's own names (`Unbound variable 'am_' in head of rule: …`), instead of the compiler's (`Undefined variable: x_1`), when it is compiled without being checked first (`synalog.compile`).
- A variable whose value a unification reads but that nothing binds (`s == am_ + 1`) is refused by the verifier, naming it: `Unbound variable 'am_': its value is read but never given in: …`. A unification counted every variable of both sides as given a value, so such a rule passed the checks and failed to compile on the compiler's names (`Undefined variable: x_1`). A unification now gives a value to a side (a variable, or a record of them) only from the other side's bound variables, in any order.
- A variable read only inside an `if … then … else` (`p == (if w > 9 then 1 else 0)`, `w` bound nowhere) is refused naming it, instead of failing to compile on the compiler's names: the safety checks did not look into its branches.
- A positional argument after named ones is named in its error, with how to fix it: `Positional argument 'am_' can not go after named arguments: name it ('am_:') or put it first.` The error only highlighted it, which is lost where errors are shown as text.
- A syntax error marks the text it is about with a line of carets under it (`^^^`): the highlight was lost where errors are shown as text, which left only the whole statement.
- A syntax error says what to write for the usual slips: `and`, `or`, `not` (`Write '&&' for 'and'.`), `;` inside a rule (a disjunction is `|`, a list `in [..]`), a variable with a capital (`sA`), an argument with two colons (`a: x:`), an empty argument (a trailing comma) and a capitalized field (`a.B`). A number's dot (`s > 3.6 and …`) was read as a field access and reported as `Subscript must be lowercase.`
- A capitalized name used as a value that nothing defines (`L == a * 2.0`) is refused as an undefined predicate. It compiled to the text `'predicate_name:L'`, which the database then failed to convert.
- On SQLite, a recursion (`WITH RECURSIVE`) no longer reads every table once per column for the types of its first rows, which SQLite does not fix: a recursion over another (`R2 := Reach(Edge: R1)`) read them past the 1000 cursors a statement may use in recent SQLite (3.54 refuses it, 3.51 did not): "VIEWs and/or subqueries nested too deep".
- Verifier errors say what to write: an unsafe negation or aggregation (where to give the variable a value, or `_`), a negative recursion cycle, a recursion without a base case, a trivial loop (with its rule), a missing `@Recursive` (`add '@Recursive(P, N);' before its rules`), a duplicate column, a raw `SqlExpr`, and inconsistent arities. An unknown column lists the predicate's columns (`Unknown column 'z' for predicate 'P'; its columns are x, y`).
- An unknown aggregation operator (`n? Stddev= x`) is reported as one, with the closest operator and the list of those there are (`+=`, `++=`, `Count=`, `Min=`, ...); an aggregated field with no operator (`n?`) lists them too. An undefined predicate or function says how to define it when no name is near; `did you mean` follows a `;` instead of a dash.
- Syntax errors say what to write: an aggregation in a head without `distinct` (`write 'distinct' after the head, 'Q(...) distinct :- ...'`), rules of a predicate distinct and not (in the parser and the compiler), aggregating rules whose operators differ (both signatures shown), an aggregation in a body (use a combine), a capital record field, a backquoted shorthand, `:-` inside parentheses, `x_` variables, an unbalanced parenthesis, an unclosed string, a stray `~`, an `if` used as a condition, unexpected text after a head, two `:-` in a rule, imports (`as`, the predicate path, imported but not defined or not used, named), functor definitions, and `Cast` with one argument.
- An unbound head variable, an unsafe negation and an unsafe aggregation name the rule's own predicates in their advice (`the body reads the column 'measure' into 'ms': write 'measure: ms' in the head`, `write '~D(w: _)'`, `'Numbers(y:)'`), and a shortened aggregation operator is matched to the one it begins (`Stddev=`: `did you mean 'StddevPop='?`).
- A type mismatch names what does not match and the rule it is in (`cannot match number with string: argument 1 of 'Log(...)' (number) and 'v' (string), in: S(x:) :- M(v:), x == Log(v)`) instead of a position the parser never filled (`at (0, 0)`), and the same one at every run.
- Every error synalog finds in a program starts with the same tag and its kind: `[ Error ] Syntax: ...` (the message, then the statement with its marker), `[ Error ] Verification: ...` (from `check`, and from `compile` when it meets an unsafe rule), `[ Error ] Compile: ...`. It replaces `Parsing:`, `Compile error:`, `Compile error in rule:` and `Type inference error:`. A predicate name is never proposed as an operator (`did you mean '='?`).
- The verifier's messages are written once: the checks' error types print the unified `VerifyError` text, which had drifted (`Negative recursion cycle detected:` against `Negative recursion cycle:`, a dash against a `;` in positional arguments). `synalog program.l verify P` for a predicate without assertions names those that have some.

## 2.10.0 - 2026-12-07

### Added

- `@Key(Pred, "col", ...)` declares columns no two rows of a predicate share the values of, a NULL equal to a NULL. Synalog trusts it, it does not check the data. A `distinct` rule that reads one keyed predicate, only filters or computes from its rows, and keeps every column of a key compiles without its `GROUP BY`, and its predicate inherits the key. On a 138k-row table, a 100-row page of such a rule drops from 18.5 ms to 1.4 ms (DuckDB).

### Changed

- A predicate's `@OrderBy` sorts its query only under its `@Limit` and on the final query, not where another query reads it, as a CTE or a grounded table: SQL keeps no order there. A page of a `distinct` rule without a key drops from 18.5 ms to 9.1 ms. A list aggregated from a predicate with an `@OrderBy` and no `@Limit` no longer reads its rows sorted: SQL never promised that order.
- ClickHouse runs programs whose predicates sort by a correlated subquery and are read by another, which it refused before.

### Fixed

- Databricks compiles `x = value` in a rule's body (`n = Count{...}`, `next = bin + 1`), which it refused as a table named `=`: its library lacked the `=` rule every other engine has.
