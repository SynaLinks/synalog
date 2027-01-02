-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET allow_experimental_nullable_tuple_type = 1;
SET transform_null_in = 1;
SET allow_suspicious_types_in_group_by = 1;
SET allow_suspicious_types_in_order_by = 1;
CREATE DATABASE IF NOT EXISTS synalog_home;

DROP TABLE IF EXISTS synalog_home.Spend;
CREATE TABLE synalog_home.Spend ENGINE = Memory AS WITH t_1_Order AS (SELECT * FROM (
  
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
t_2_Price AS (SELECT * FROM (
  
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
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_Order.who AS who,
  (((SUM(((((t_0_Order.n) * (Price.p)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_0_Order.n) * (Price.p)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_0_Order.n) * (Price.p)) * toInt8(1)) - ((toFloat64(t_0_Order.n)) * (toFloat64(Price.p)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(((((t_0_Order.n) * (Price.p)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_0_Order.n) * (Price.p)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_0_Order.n) * (Price.p)) * toInt8(1)) - ((toFloat64(t_0_Order.n)) * (toFloat64(Price.p)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(((((t_0_Order.n) * (Price.p)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_0_Order.n) * (Price.p)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_0_Order.n) * (Price.p)) * toInt8(1)) - ((toFloat64(t_0_Order.n)) * (toFloat64(Price.p)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) - (SUM(toFloat64(((((t_0_Order.n) * (Price.p)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_0_Order.n) * (Price.p)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_0_Order.n) * (Price.p)) * toInt8(1)) - ((toFloat64(t_0_Order.n)) * (toFloat64(Price.p)))) > 4.6e18, 0), 'integer overflow') /* overflow */))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS total
FROM
  t_1_Order AS t_0_Order, t_2_Price AS Price
WHERE
  (t_0_Order.state = 'paid') AND
  (Price.item = t_0_Order.item)
GROUP BY 1;

-- Interacting with table synalog_home.Spend

SELECT
  Spend.who AS a,
  t_0_Spend.who AS b
FROM
  synalog_home.Spend AS Spend, synalog_home.Spend AS t_0_Spend
WHERE
  (Spend.who < t_0_Spend.who) AND
  (((((Spend.total) - (t_0_Spend.total)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Spend.total) - (t_0_Spend.total)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Spend.total) - (t_0_Spend.total)) * toInt8(1)) - ((toFloat64(Spend.total)) - (toFloat64(t_0_Spend.total)))) > 4.6e18, 0), 'integer overflow') /* overflow */) <= 10) AND
  (((((t_0_Spend.total) - (Spend.total)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_0_Spend.total) - (Spend.total)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_0_Spend.total) - (Spend.total)) * toInt8(1)) - ((toFloat64(t_0_Spend.total)) - (toFloat64(Spend.total)))) > 4.6e18, 0), 'integer overflow') /* overflow */) <= 10) ORDER BY a, b;