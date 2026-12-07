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

- Types are inferred inside a negation (`~P(x)`) and an aggregate's body (`Count{…}`), as they are elsewhere in a rule, and an aggregate's value is its aggregate's type (`n = Count{…}` is a number): a variable a negated predicate takes in a column of another type is refused at compile time, as the positive predicate was, instead of failing at run time (comparing a number with text, which every engine but SQLite and MySQL refuses). So is an assertion whose `∃` applies a predicate to arguments in the wrong columns, explained with what each variable stands for.
