# A list's values in order, and its distinct values in order: numbers as
# numbers (2 before 10).
# Expect: rows L = [([1, 2, 10, 10], [1, 2, 10])]
L(sorted: Sort([10, 1, 10, 2]), unique: Unique([10, 1, 10, 2]));
