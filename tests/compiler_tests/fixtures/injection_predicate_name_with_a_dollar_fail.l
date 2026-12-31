# Test: A predicate name holds no dollar. (from tests/programs/injection/predicate_name_with_a_dollar.l)
# Expected Message: Could not parse predicate call: write 'Name(column: value)', the name starting with a capital.
A${x}(y: 1);
Q(y:) :- A${x}(y:);
