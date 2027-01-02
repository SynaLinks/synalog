# Verifier Test: the same column twice in a head
# Expected Error: ArityError.duplicateColumn
# Expected Message: Column 'x' appears twice in the head of 'V'
#
# V(x:, x:) would silently produce one column.

# ERROR: x appears twice
V(x:, x:) :- x in [1];
