# -0.0 is 0: equal to it, one group, one value, and written "0".
# Expect: valid
# Expect: rows Equal = [(1,), (2,), (3,)]
# Expect: rows Groups = [(3,)]
# Expect: rows Text = [("0",)]
F(i: 1, x: 0.0);
F(i: 2, x: -0.0);
F(i: 3, x: 0.0 * -1);
@OrderBy(Equal, "i");
Equal(i:) :- F(i:, x:), x == 0;
Group(x:, n? += 1) distinct :- F(x:);
Groups(n:) :- Group(n:);
Text(t:) distinct :- F(x:), t == ToString(x);
