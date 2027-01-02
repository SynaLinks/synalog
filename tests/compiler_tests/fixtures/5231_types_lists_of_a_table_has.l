# Test: Whether a column declared a list holds a value. (from tests/programs/types/lists_of_a_table.l)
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
