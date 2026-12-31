# `..s` in a record.
# Expect: error Field ..<rest_of> in record literals is not currently supported
P(a: 1);
Q(r: {a: 1, ..s}) :- P(..s);
