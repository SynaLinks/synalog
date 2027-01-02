# Test: Importing a predicate the file does not define. (from tests/programs/modules/error_missing_predicate.l)
# Expected Message: Predicate imported but not defined: 'lib.shop' defines no 'Ghost'
import lib.shop.Ghost;
Q(x:) :- Ghost(x:);
