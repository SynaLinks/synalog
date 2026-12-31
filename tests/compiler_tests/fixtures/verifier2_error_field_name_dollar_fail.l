# Test: Refused: field name dollar. (from tests/programs/verifier2/error_field_name_dollar.l)
# Expected Message: A field name may not hold '$'
E(a: 1, b: 2);
E(a: 2, b: 3);
N(n: 1, s: "x");
N(n: 2, s: "y");
N(n: 3, s: "z");
Q(`a$b`: 1);
