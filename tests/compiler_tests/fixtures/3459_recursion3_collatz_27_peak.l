# Test: The highest number on the way from 27. (from tests/programs/recursion3/collatz_27_peak.l)

@Recursive(C, 120);
C(i: 0, x: 27) distinct;
C(i: i + 1, x: (if x % 2 == 0 then Div(x, 2) else 3 * x + 1)) distinct :- C(i:, x:), x != 1;
Q(m? Max= x) distinct :- C(x:);
