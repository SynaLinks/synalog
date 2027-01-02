# Development

## Building from source

The project uses [maturin](https://www.maturin.rs/) to build the Python wheel from the Rust crate:

```bash
pip install maturin
maturin develop --release    # install into the active venv
maturin build --release      # produce a wheel in target/wheels/
```

### Z3 and Clingo

[Proofs of assertions](assertions.md#proving-assertions) need Z3, and [constrained search](language/constrained-search.md) needs Clingo: both are built from source and linked into the package. The first build takes minutes, and needs CMake 3.26 or later, Python and a C++20 compiler with `<format>` for Z3 (GCC 13, Clang 17, Xcode 15 or Visual Studio 2022). On macOS, set `MACOSX_DEPLOYMENT_TARGET=13.3` or later: `<format>` needs it.

```bash
MACOSX_DEPLOYMENT_TARGET=13.3 maturin build --release                     # the variable is for macOS only
cargo test --lib prover
python -m pytest tests/cli/test_proofs.py
SYNALOG_PROOF_PROGRAMS=5000 python -m pytest tests/cli/test_proofs.py -k ever_violated
```

The last one proves random programs, then runs them on random databases: nothing proved may have a counterexample. Run it after any change to `src/prover/`, or to the queries the compiler writes.

## Running the tests

Run the full Rust test suite:

```bash
cargo test
```

Run specific test groups:

```bash
cargo test --lib                        # unit tests
cargo test --test compiler_tests        # compiler golden tests (all engines)
cargo test --test parser_tests          # parser golden tests
cargo test --test verifier_tests        # programs the verifier refuses, and with which message
cargo test --test search_tests          # search feature tests (all engines)
cargo test --test verus_proofs          # the Verus proofs of verified/
cargo test --test type_intersection     # the type inference against the proved intersection
```

### Verified algorithms

The graph algorithms of the verifier and the compiler (which predicates are
recursive, which recursion goes through a negation, which predicate cuts a
mutual recursion, the order a program's tables and loops run in), the
contradiction warning, pagination, quoting and the `Cast` type-name check live in the `verified/` crate, written in
[Verus](https://github.com/verus-lang/verus): each function carries a
specification that Verus proves it meets. A plain `cargo build` erases the
proofs, so building synalog needs no Verus. Checking them does:

```bash
shell/install-verus.sh                  # the Verus release, and the Rust toolchain it requires
export PATH="$HOME/.verus/verus-arm64-macos:$PATH"   # the line the script prints
cargo test --test verus_proofs          # or: cd verified && cargo verus verify
```

`cargo test` runs `verus_proofs`, so it fails without Verus installed.

The repository also ships a `shell/test.sh` orchestrator (run it from anywhere; it cd's to the repo root):

```bash
shell/test.sh              # run all tests
shell/test.sh unit         # unit tests only (fast)
shell/test.sh golden       # golden reference tests only (parser + compiler)
shell/test.sh e2e          # end-to-end tests against live SQL engines
shell/test.sh quick        # unit + parser golden (no SQL compilation)
```

Python steps run through `uv run`, so the project virtualenv supplies pytest and the engine drivers. The `e2e` step builds the extension into the venv and starts the server engines (PostgreSQL, Trino, Presto, a Spark Thrift Server standing in for Databricks, ClickHouse, MySQL and an emulator of BigQuery) itself via Docker Compose. A test the emulator fails has to pass on GoogleSQL, Google's reference implementation (`tests/e2e/googlesql.py` downloads it once, in `.cache/`). Those that GoogleSQL cannot run either are in `tests/e2e/emulator_faults.py`: a listed test that passes is reported, so take it off the list.

`SYNALOG_E2E_ENGINES` runs the end-to-end tests of some engines only, a comma list (`SYNALOG_E2E_ENGINES=psql,trino uv run pytest tests/e2e`); CI runs each engine in a job of its own this way, in parallel, starting only that engine's server. `SYNALOG_E2E_SHARD=2/3` runs the second third of the selected tests, split by fixture: CI splits Trino, Presto and Spark, whose every query pays a fixed cost, into three jobs each.

## Golden test generation

Every fixture of `tests/compiler_tests/fixtures/` has a golden SQL file on every engine, or names in a comment the message Synalog refuses it with:

```
# Expected Message: ...                   (refused on every engine, a `_fail.l` fixture)
# Expected Message (trino, presto): ...   (refused on these)
```

The Python Logica compiler writes the goldens a new fixture lacks, to serve as the reference:

```bash
cd tests/compiler_tests && python3 generate_expected_sql.py
cd tests/parser_tests && python3 generate_expected_json.py
```

Requires `pip install logica`. Neither script overwrites a golden: many are Synalog's own, for the reasons `tests/compiler_tests/DEVIATIONS.md` gives, and the first script says which of them Logica compiles to another SQL.

Where Synalog deviates on purpose, `SYNALOG_BLESS=duckdb,psql cargo test --test compiler_tests` writes its SQL instead (a comma list of engines, or `all`), and `SYNALOG_BLESS=parser cargo test --test parser_tests` the JSON of syntax Logica does not have. Such a golden proves nothing by itself: review the diff, give the program to `tests/programs` with rows worked out by hand, and run the e2e suite. Logica has no ClickHouse or MySQL dialect: their goldens are all written this way.

A program or a fixture that reads a table says what the table holds, and the tests fill it on each engine:

```
# Table: orders(id: Int, amount: Decimal(12, 2)) = [(1, "2.50"), (2, None)]
```

## Project structure

```
src/
  lib.rs                  # Public API: parser, compiler, verifier, errors
  errors.rs               # Unified error types with help messages
  python.rs               # PyO3 bindings (the _synalog extension module)
  parser/
    parse.rs              # Synalog syntax -> JSON AST
    rewrite.rs            # AST rewrites (aggregation, multi-body)
    json.rs               # Custom JSON implementation
  compiler/
    universe.rs           # SynalogProgram: AST -> SQL compilation
    annotations.rs        # @OrderBy, @Limit, @Recursive, etc.
    dialects.rs           # Engine-specific SQL generation
    expr_translate.rs     # Expression -> SQL translation
    rule_translate.rs     # Rule -> SQL translation
    functors.rs           # Functor expansion (@Make)
    type_inference/       # Type checking subsystem
  verifier/
    mod.rs                # Validation entry point
    safety.rs             # Variable binding checks
    stratification.rs     # Negative cycle detection
    arity.rs              # Argument count consistency
    recursion.rs          # Recursion safety checks
    reserved.rs           # Reserved predicate name check
verified/                 # Algorithms proved correct with Verus
python/
  synalog/__init__.py     # Python package wrapper
  synalog/cli.py          # The synalog command
  synalog/runners.py      # Local SQL runners (duckdb, sqlite, psql)
tests/
  compiler_tests/         # Golden SQL tests per engine
  parser_tests/           # Golden JSON tests
  verifier_tests/         # Programs the verifier refuses
  programs/               # Programs with the rows expected of them
  cli/                    # CLI tests (pytest)
  search_tests.rs         # Search feature integration tests
  e2e/                    # End-to-end tests against live engines
```

## Versioning

A release number says what an upgrade can break. Synalog's surface is the language, the Python API, the CLI, and the rows the compiled SQL gives:

| Release | What it may change |
|---------|--------------------|
| **Major** (`3.0.0`) | A program that compiled is refused, or its rows change; a function, argument or command is removed or renamed. |
| **Minor** (`2.10.0`) | Additions: a directive, a function, an engine, an option. Every program that compiled still compiles, to the same rows. |
| **Patch** (`2.9.1`) | Fixes that change no program's rows except to correct them: a crash, a refusal that should not be, SQL an engine rejects, a wrong row. |

The SQL's text is not part of the surface, only its rows: a faster query giving the same rows is a minor or patch change. Rows come in the order `@OrderBy` gives, nowhere else, so the order of rows SQL leaves unordered is not part of it either.

A change is described where it is made: each pull request adds its lines to [`CHANGELOG.md`](https://github.com/synalinks/synalog/blob/main/CHANGELOG.md), under `## Unreleased`, in the heading that fits: `### Breaking`, `### Added`, `### Changed`, `### Fixed`. The headings it has set the release's number: `Breaking`, a major; `Added`, a minor; otherwise a patch.

The version is written once, in `Cargo.toml`'s `[workspace.package]`: both crates inherit it, and maturin gives it to the Python package.

## Releasing

1. In `CHANGELOG.md`, rename `## Unreleased` to the release (`## 2.10.0 - 2026-12-14`) and start a new empty `## Unreleased` above it.
2. Set the version in `Cargo.toml`'s `[workspace.package]`, then run `cargo check` so `Cargo.lock` follows.
3. Merge that, then tag the merge commit and push the tag:

```bash
git tag v2.10.0
git push origin v2.10.0
```

Publishing is automated by `.github/workflows/release.yml`, which triggers on the tag. It first checks that the tag is the version in `Cargo.toml` and that `CHANGELOG.md` has its section, and stops otherwise; once the wheels are on PyPI, it creates the GitHub release with that section as its notes.

The workflow builds abi3 wheels (`cp310-abi3-*`, one wheel per platform/arch covers every Python ≥ 3.10) plus free-threaded (`python3.14t`) wheels for Linux (glibc and musl), Windows and macOS, builds the sdist, attests build provenance, and uploads everything with `maturin upload --skip-existing`. The regular `CI.yml` workflow builds the same wheels, except those for macOS, on every pull request and push to `main` to validate them, but never publishes.

One-time setup on the GitHub repository:

1. Create an Environment named `pypi` (Settings → Environments), ideally restricted to tags matching `v*`.
2. Add the `PYPI_API_TOKEN` secret on that environment.

The release can also be launched manually from the Actions UI (`workflow_dispatch`); only tag builds reach the publish step.

## Documentation

The documentation site is built with [Zensical](https://zensical.org/):

```bash
pip install zensical
zensical serve     # live preview at http://localhost:8000
zensical build     # static site in site/
```

Or use the all-in-one script, which installs the toolchain, rebuilds the crate, regenerates the documentation examples and starts the live preview:

```bash
./shell/doc.sh
```

It deploys to GitHub Pages automatically on push via `.github/workflows/docs.yml`.

### Documentation examples

The example projects (`docs/examples/shop/`, `docs/examples/smoke/`) are laid out as every Synalog project is: `tables/`, `entities/`, `relationships/`, `rules/`, a `synalog.toml`, and their data in `data/<table>.csv`. `run.py` loads the data into an in-memory DuckDB, checks every file, runs the predicate its front matter names, and writes the results to `<project>.log`.

The feature examples (aggregation, functors, recursion, ...) are single `.l` programs with their data as inline facts. For those, the `run.py` harness validates each program with `synalog.check()`, compiles every predicate listed in its `# run:` header, executes the SQL on an in-memory DuckDB, and writes the combined output to the matching `.log` file. A `# load: <file>.csv as <table>` header loads a CSV from `docs/examples/` into a DuckDB table before the predicates run. The `Today`/`Now` built-in concepts need no special handling, since the compiler inlines them per dialect:

```bash
python3 docs/examples/run.py              # all examples
python3 docs/examples/run.py recursion    # a single example
```

The pages include both files via snippets, so every example shown on the site is guaranteed to validate, compile and run. After changing an example (or the compiler), re-run the harness and commit the regenerated `.log` files.
