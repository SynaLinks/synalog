# A tuple is compared with a set of values.
# Expect: error a tuple belongs to a predicate ('(x, y) ∈ R'), not to a set of values
P(x: 1);
@Assert(P, s: '∀ x, P x → (x, x) ∈ {1, 2}');
