# Something follows a mark.
# Expect: error incorrect place: write 'couldbe' once, right after the head's ')'
P(x: 1);
Q(x:) couldbe foo :- P(x:);
