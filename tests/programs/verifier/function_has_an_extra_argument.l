# The second argument was dropped: Range(3, 5) ran as Range(3).
# Expect: error 'Range' takes 1 argument, not 2: write 'Range(n)'
@OrderBy(Q, "y");
Q(y:) :- y in Range(3, 5);
