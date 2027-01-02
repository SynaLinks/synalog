# Verifier Test: Assertion whose statement does not parse
# Expected Error: invalidAssertion
# Expected Message: Invalid assertion 'Ancestor.transitive': expected a formula, found the end of the statement
#
# The statement stops after the arrow: an implication needs a conclusion.

@Assert(Ancestor, transitive: "∀ x y z, Ancestor x y → Ancestor y z →");

Ancestor(x:, y:) :- parent(x:, y:);
