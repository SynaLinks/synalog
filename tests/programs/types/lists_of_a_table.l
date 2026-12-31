# Columns declared lists: their items, how many they are, whether one is there.
# Expect: valid
# Expect: rows Item = [(1, "ink"), (1, "pen"), (3, "ink")]
# Expect: rows Total = [(1, 7), (3, 5)]
# Expect: rows Count = [(1, 2), (2, 0), (3, 1)]
# Expect: rows Has = [(1,), (3,)]
# Table: baskets(id: Int, items: [Str], sizes: [Int]) = [(1, ["pen", "ink"], [3, 4]), (2, [], []), (3, ["ink"], [5])]
Baskets(id:, items:, sizes:) :-
  baskets(id:, items:, sizes:), id ~ Required(Int), items ~ [Str], sizes ~ [Int];
@OrderBy(Item, "id", "item");
Item(id:, item:) :- Baskets(id:, items:), item in items;
@OrderBy(Total, "id");
Total(id:, total? += size) distinct :- Baskets(id:, sizes:), size in sizes;
@OrderBy(Count, "id");
Count(id:, n: Size(items)) :- Baskets(id:, items:);
@OrderBy(Has, "id");
Has(id:) :- Baskets(id:, items:), "ink" in items;
