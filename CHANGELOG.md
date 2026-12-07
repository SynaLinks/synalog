# Changelog

What changes from one release of Synalog to the next, for someone deciding
whether to upgrade. How a release is numbered:
[Versioning](docs/development.md#versioning). Releases up to 2.9.0 are
described by their commits only.

Each pull request adds its lines under Unreleased; a release turns that
section into its own (`## 2.10.0 - 2026-12-14`), and its GitHub release
carries it.

## Unreleased

### Breaking

- Every built-in runs on every engine, with the same result; those that cannot are removed. 198 functions inherited from BigQuery's catalog compiled on every engine to SQL only BigQuery has. Removed, with what to use instead:
  - kept elsewhere under another name: `ArrayAgg` (`List=`), `ArrayConcatAgg` (`++=`), `ArrayLength` (`Size`), `ArrayToString` (`Join`), `CharLength` (`Length`), `RegexpMatch` (`RegexpContains`), `ApproxCountDistinct` (`Count=`), `SafeDivide` (`/`, null for a zero divisor), `CurrentDate`/`CurrentTimestamp` (`Today`/`Now`), `Concat` (`ArrayConcat`);
  - dates and times as BigQuery types (`Date*`, `Datetime*`, `Time*`, `Timestamp*`, `Unix*`, `Parse*`, `Format*`): dates are ISO text, with `DateAddDay`, `DateDiffDay`, `Substr` and `ToString` (docs/language/temporal.md);
  - no syntax reaches them: window functions (`Rank`, `RowNumber`, `Lag`, `Lead`, `Ntile`, …; `Cumulative*` and `Window*` remain) and two-argument aggregates (`Corr`, `CovarPop`, `CovarSamp`);
  - BigQuery only: geography (`St*`), networks (`Net*`), keysets and AEAD encryption (`Keys*`, `Aead*`), HyperLogLog (`Hll*`), approximate quantiles and tops, protocol buffers, `BitCast*`, `CodePoints*`, `FarmFingerprint`, `Safe*` arithmetic, hashes and base64 (SQLite has none), `GenerateUuid`, `Rand`, `RangeOf`, `TimestampAddDays`, `ToUInt64`, and the bitwise aggregates.

### Added

- `VarPop=`, `VarSamp=`, `StddevPop=`, `StddevSamp=` on SQLite; `Sinh`, `Cosh`, `Tanh`, `Asinh`, `Acosh`, `Atanh` on MySQL, ClickHouse, Trino and Presto; `Countif=`, `LogicalAnd=`, `LogicalOr=` everywhere.

### Fixed

- `ILike`, `Median=` (exact on every engine: ClickHouse's `median` approximated, MySQL, Trino and Presto had none), `DateAddDay` and `DateDiffDay` (an ISO date; DuckDB had SQLite's SQL), `Sort` and `Unique` (DuckDB, ClickHouse, Trino, Presto, Databricks; MySQL refused them and sorted `Unique` as text), `SomeValue=` on SQLite, a sample's variance of one value on ClickHouse (null, not NaN), and a window over a constant partition on MySQL (`CumulativeSum(x, 1, t)`).
- A test runs every built-in on every engine (`test_every_builtin_runs_in_a_program`).
