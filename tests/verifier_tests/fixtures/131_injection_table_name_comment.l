# Verifier Test: A table name holds no comment.
# Expected Error: UndefinedError.undefinedPredicate
# Expected Message: Undefined predicate 'Users--x': not defined and not a built-in
#
# (from tests/programs/injection/table_name_comment.l)

Q(x:) :- Users--x(x:);
