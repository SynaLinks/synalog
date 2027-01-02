# Verifier tests

Programs the verifier must refuse. They parse, and upstream Python Logica
compiles most of them, to SQL that loops, contradicts itself or fails on the
engine; `python3 generate_expected_sql.py` says which.

Each fixture names, in its first lines, the kind of its error and a part of
what the verifier says, enough to show it names the right cause:

```
# Verifier Test: a type given to a variable the rule does not have.
# Expected Error: invalidTyping
# Expected Message: Invalid type: 'y ~ Int' gives a type to a variable the rule does not have
```

```bash
cargo test --test verifier_tests
```

Programs the compiler or the parser refuses are fixtures of `compiler_tests/`
(`# Expected Message:`, see docs/development.md).
