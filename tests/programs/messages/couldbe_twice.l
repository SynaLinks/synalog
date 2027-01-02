# A mark written twice.
# Expect: error Too many denotations: write 'couldbe' once
P(x: 1);
Q(x:) couldbe couldbe :- P(x:);
