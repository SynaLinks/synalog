# Changelog

What changes from one release of Synalog to the next, for someone deciding
whether to upgrade. How a release is numbered:
[Versioning](docs/development.md#versioning). Releases up to 2.9.0 are
described by their commits only.

Each pull request adds its lines under Unreleased; a release turns that
section into its own (`## 2.10.0 - 2026-12-14`), and its GitHub release
carries it.

## Unreleased

### Fixed

- A built-in's argument of the wrong type is refused at compile time instead of by the database at run time: arithmetic (`-`, `*`, `/`, `%`, `^`) and math functions (`Round`, `Sqrt`, …), numeric aggregates (`+=`, `Avg`, `Median`, …), text functions (`Upper`, `Substr`, `Replace`, `Like`, `Lpad`, …) and logic (`&&`, `||`, `!`). A function that takes more than one type (`Length`, `Max`, `Coalesce`, `++=`, `StringAgg`) is left free.
