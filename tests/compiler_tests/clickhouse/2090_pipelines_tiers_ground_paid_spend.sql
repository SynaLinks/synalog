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

DROP TABLE IF EXISTS synalog_home.Paid;
CREATE TABLE synalog_home.Paid ENGINE = MergeTree ORDER BY tuple() AS WITH t_1_Order AS (SELECT * FROM (
  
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
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_Order.id AS id,
  t_0_Order.who AS who,
  t_0_Order.item AS item,
  t_0_Order.n AS n
FROM
  t_1_Order AS t_0_Order
WHERE
  (t_0_Order.state = 'paid');

-- Interacting with table synalog_home.Paid

DROP TABLE IF EXISTS synalog_home.Spend;
CREATE TABLE synalog_home.Spend ENGINE = MergeTree ORDER BY tuple() AS WITH t_0_Price AS (SELECT * FROM (
  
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
  Paid.who AS who,
  (((SUM(((((Paid.n) * (Price.p)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Paid.n) * (Price.p)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Paid.n) * (Price.p)) * toInt8(1)) - ((toFloat64(Paid.n)) * (toFloat64(Price.p)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(((((Paid.n) * (Price.p)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Paid.n) * (Price.p)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Paid.n) * (Price.p)) * toInt8(1)) - ((toFloat64(Paid.n)) * (toFloat64(Price.p)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(((((Paid.n) * (Price.p)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Paid.n) * (Price.p)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Paid.n) * (Price.p)) * toInt8(1)) - ((toFloat64(Paid.n)) * (toFloat64(Price.p)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) - (SUM(toFloat64(((((Paid.n) * (Price.p)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Paid.n) * (Price.p)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Paid.n) * (Price.p)) * toInt8(1)) - ((toFloat64(Paid.n)) * (toFloat64(Price.p)))) > 4.6e18, 0), 'integer overflow') /* overflow */))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS total
FROM
  synalog_home.Paid AS Paid, t_0_Price AS Price
WHERE
  (Price.item = Paid.item)
GROUP BY 1;

-- Interacting with table synalog_home.Spend

WITH t_0_TierCount AS (SELECT
  CASE WHEN (Spend.total >= 40) THEN 'gold' WHEN (Spend.total >= 15) THEN 'silver' ELSE 'bronze' END AS tier,
  (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Spend AS Spend
GROUP BY 1)
SELECT
  TierCount.tier AS tier,
  TierCount.n AS n
FROM
  t_0_TierCount AS TierCount ORDER BY tier, n;