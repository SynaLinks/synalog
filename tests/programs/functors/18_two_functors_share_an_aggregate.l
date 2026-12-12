# Two functors over a series share the copy of its aggregating predicate.
# Expect: rows R = [(6, 1)]
Series(t: 1, v: 10);
Series(t: 2, v: 20);
Recent(t: 1, v: 5);
Recent(t: 5, v: 6);
End() Max= t :- Series(t:);
Last(v:) :- Series(t:, v:), t == End();
AtEnd(n? += 1) distinct :- Series(t:), t == End();
LastRecent := Last(Series: Recent);
AtEndRecent := AtEnd(Series: Recent);
R(v:, n:) :- LastRecent(v:), AtEndRecent(n:);
