---
name: Total
description: Three numbers.
---
# Verifier Test: The named predicate must be ordered.
# Expected Error: OrderByError.missingOrderBy
# Expected Message: Missing @OrderBy for 'Total', the predicate this file is about
#
# (from tests/programs/front_matter/10_name_not_ordered.l)

Total(x:) :- x in [1, 2, 3];
