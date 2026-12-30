-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_3_Order AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS who,
      'tea' AS item,
      3 AS n,
      'paid' AS state
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS who,
      'cake' AS item,
      1 AS n,
      'paid' AS state
   UNION ALL
  
    SELECT
      3 AS id,
      'ann' AS who,
      'cake' AS item,
      2 AS n,
      'refunded' AS state
   UNION ALL
  
    SELECT
      4 AS id,
      'cy' AS who,
      'tea' AS item,
      5 AS n,
      'paid' AS state
   UNION ALL
  
    SELECT
      5 AS id,
      'dee' AS who,
      'coffee' AS item,
      2 AS n,
      'pending' AS state
   UNION ALL
  
    SELECT
      6 AS id,
      'bob' AS who,
      'tea' AS item,
      1 AS n,
      'paid' AS state
   UNION ALL
  
    SELECT
      7 AS id,
      'cy' AS who,
      'coffee' AS item,
      4 AS n,
      'paid' AS state
   UNION ALL
  
    SELECT
      8 AS id,
      'ann' AS who,
      'coffee' AS item,
      1 AS n,
      'pending' AS state
   UNION ALL
  
    SELECT
      9 AS id,
      'eve' AS who,
      'cake' AS item,
      6 AS n,
      'paid' AS state
   UNION ALL
  
    SELECT
      10 AS id,
      'eve' AS who,
      'tea' AS item,
      2 AS n,
      'refunded' AS state
  
) AS UNUSED_TABLE_NAME  ),
t_4_Price AS (SELECT * FROM (
  
    SELECT
      'tea' AS item,
      4 AS p
   UNION ALL
  
    SELECT
      'cake' AS item,
      9 AS p
   UNION ALL
  
    SELECT
      'coffee' AS item,
      6 AS p
  
) AS UNUSED_TABLE_NAME  ),
t_1_Spend AS (SELECT
  t_2_Order.who AS who,
  SUM((CASE WHEN TYPEOF((t_2_Order.n) * (Price.p)) = 'real' AND TYPEOF(t_2_Order.n) = 'integer' AND TYPEOF(Price.p) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_Order.n) * (Price.p) END)) AS total
FROM
  t_3_Order AS t_2_Order, t_4_Price AS Price
WHERE
  (t_2_Order.state = 'paid') AND
  (Price.item = t_2_Order.item)
GROUP BY t_2_Order.who)
SELECT
  Spend.who AS a,
  t_0_Spend.who AS b
FROM
  t_1_Spend AS Spend, t_1_Spend AS t_0_Spend
WHERE
  (Spend.who < t_0_Spend.who) AND
  ((CASE WHEN TYPEOF((Spend.total) - (t_0_Spend.total)) = 'real' AND TYPEOF(Spend.total) = 'integer' AND TYPEOF(t_0_Spend.total) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Spend.total) - (t_0_Spend.total) END) <= 10) AND
  ((CASE WHEN TYPEOF((t_0_Spend.total) - (Spend.total)) = 'real' AND TYPEOF(t_0_Spend.total) = 'integer' AND TYPEOF(Spend.total) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_0_Spend.total) - (Spend.total) END) <= 10) ORDER BY a NULLS LAST, b NULLS LAST;