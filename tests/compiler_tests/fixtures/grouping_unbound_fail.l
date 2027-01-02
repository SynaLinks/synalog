# Compiler Test: Grouping Unbound (should fail)
# Expected Message: Unbound variable 'category' in head of rule: Test(category, total)
# Grouping variable never bound.


Sales(amount) :- amount in Range(100);
Test(category, total) :- total == Sum(amount), Sales(amount);
