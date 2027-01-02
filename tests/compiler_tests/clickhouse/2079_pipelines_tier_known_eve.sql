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

DROP TABLE IF EXISTS synalog_home.Person;
CREATE TABLE synalog_home.Person ENGINE = Memory AS WITH t_1_Order AS (SELECT * FROM (
  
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
  t_0_Order.who AS who
FROM
  t_1_Order AS t_0_Order
GROUP BY 1;

-- Interacting with table synalog_home.Person

DROP TABLE IF EXISTS synalog_home.Tier;
CREATE TABLE synalog_home.Tier ENGINE = MergeTree ORDER BY tuple() AS WITH t_1_Order AS (SELECT * FROM (
  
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
  
) AS UNUSED_TABLE_NAME  ),
t_0_Spend AS (SELECT
  t_1_Order.who AS who,
  (((SUM(((((t_1_Order.n) * (Price.p)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_1_Order.n) * (Price.p)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_1_Order.n) * (Price.p)) * toInt8(1)) - ((toFloat64(t_1_Order.n)) * (toFloat64(Price.p)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(((((t_1_Order.n) * (Price.p)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_1_Order.n) * (Price.p)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_1_Order.n) * (Price.p)) * toInt8(1)) - ((toFloat64(t_1_Order.n)) * (toFloat64(Price.p)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(((((t_1_Order.n) * (Price.p)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_1_Order.n) * (Price.p)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_1_Order.n) * (Price.p)) * toInt8(1)) - ((toFloat64(t_1_Order.n)) * (toFloat64(Price.p)))) > 4.6e18, 0), 'integer overflow') /* overflow */))) * toInt8(1)) - (SUM(toFloat64(((((t_1_Order.n) * (Price.p)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_1_Order.n) * (Price.p)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_1_Order.n) * (Price.p)) * toInt8(1)) - ((toFloat64(t_1_Order.n)) * (toFloat64(Price.p)))) > 4.6e18, 0), 'integer overflow') /* overflow */))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS total
FROM
  t_1_Order, t_2_Price AS Price
WHERE
  (t_1_Order.state = 'paid') AND
  (Price.item = t_1_Order.item)
GROUP BY 1)
SELECT
  Spend.who AS who,
  CASE WHEN (Spend.total >= 40) THEN 'gold' WHEN (Spend.total >= 15) THEN 'silver' ELSE 'bronze' END AS tier
FROM
  t_0_Spend AS Spend;

-- Interacting with table synalog_home.Tier

WITH t_0_NoTier AS (SELECT
  t_1_Person.who AS who
FROM
  synalog_home.Person AS t_1_Person
WHERE
  NOT (t_1_Person.who IS NOT NULL AND if(toTypeName(t_1_Person.who) LIKE '%Float%' AND CAST(t_1_Person.who AS Nullable(String)) = '-0', '0', CAST(t_1_Person.who AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    t_2_Tier.who AS synalog_k0
  FROM
    synalog_home.Tier AS t_2_Tier
  GROUP BY 1) AS synalog_m)))
SELECT
  1 AS ok
FROM
  synalog_home.Person AS Person
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    t_0_NoTier AS NoTier
  WHERE
    (NoTier.who = 'eve')) IS NULL) AND
  (Person.who = 'eve');