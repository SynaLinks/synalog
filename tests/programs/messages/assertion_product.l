# Synalog has no product aggregate.
# Expect: error '∏' (a product) is not supported
P(x: 1);
@Assert(P, s: '∏ x ∈ P, x = 1');
