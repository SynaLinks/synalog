---
name: Nope
description: Three numbers.
---
# Test: The name must be a predicate of the file. (from tests/programs/front_matter/09_name_not_defined.l)
# Expected Message: Front matter names 'Nope', which this file does not define (Total)
@OrderBy(Total, "x");
Total(x:) :- x in [1, 2, 3];
