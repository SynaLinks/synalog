# A key of two columns: every row kept, as no two share both.
# Expect: rows Lines = [(1, 1, "pen"), (1, 2, "ink"), (2, 1, "pen")]
@Key(OrderLines, "order_id", "line");
OrderLines(order_id: 1, line: 1, item: "pen");
OrderLines(order_id: 1, line: 2, item: "ink");
OrderLines(order_id: 2, line: 1, item: "pen");
@OrderBy(Lines, "order_id", "line");
Lines(order_id:, line:, item:) distinct :- OrderLines(order_id:, line:, item:);
