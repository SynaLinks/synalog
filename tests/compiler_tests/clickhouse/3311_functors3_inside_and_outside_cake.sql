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

DROP TABLE IF EXISTS synalog_home.F;
CREATE TABLE synalog_home.F ENGINE = Memory AS WITH t_1_Sale AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'north' AS region,
      'tea' AS product,
      120 AS amount
   UNION ALL
  
    SELECT
      2 AS id,
      'north' AS region,
      'cake' AS product,
      40 AS amount
   UNION ALL
  
    SELECT
      3 AS id,
      'south' AS region,
      'tea' AS product,
      75 AS amount
   UNION ALL
  
    SELECT
      4 AS id,
      'south' AS region,
      'coffee' AS product,
      210 AS amount
   UNION ALL
  
    SELECT
      5 AS id,
      'east' AS region,
      'cake' AS product,
      55 AS amount
   UNION ALL
  
    SELECT
      6 AS id,
      'east' AS region,
      'tea' AS product,
      130 AS amount
   UNION ALL
  
    SELECT
      7 AS id,
      'north' AS region,
      'coffee' AS product,
      95 AS amount
   UNION ALL
  
    SELECT
      8 AS id,
      'south' AS region,
      'cake' AS product,
      20 AS amount
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Sale.id AS id
FROM
  t_1_Sale AS Sale
WHERE
  (Sale.product = 'cake');

-- Interacting with table synalog_home.F

WITH t_1_Sale AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'north' AS region,
      'tea' AS product,
      120 AS amount
   UNION ALL
  
    SELECT
      2 AS id,
      'north' AS region,
      'cake' AS product,
      40 AS amount
   UNION ALL
  
    SELECT
      3 AS id,
      'south' AS region,
      'tea' AS product,
      75 AS amount
   UNION ALL
  
    SELECT
      4 AS id,
      'south' AS region,
      'coffee' AS product,
      210 AS amount
   UNION ALL
  
    SELECT
      5 AS id,
      'east' AS region,
      'cake' AS product,
      55 AS amount
   UNION ALL
  
    SELECT
      6 AS id,
      'east' AS region,
      'tea' AS product,
      130 AS amount
   UNION ALL
  
    SELECT
      7 AS id,
      'north' AS region,
      'coffee' AS product,
      95 AS amount
   UNION ALL
  
    SELECT
      8 AS id,
      'south' AS region,
      'cake' AS product,
      20 AS amount
  
) AS UNUSED_TABLE_NAME  ),
t_0_I AS (SELECT
  (((SUM(Sale.amount)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(Sale.amount)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(Sale.amount)) * toInt8(1)) - (SUM(toFloat64(Sale.amount)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  t_1_Sale AS Sale, synalog_home.F AS F
WHERE
  (F.id = Sale.id)),
t_2_O AS (SELECT
  (((SUM(t_3_Sale.amount)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(t_3_Sale.amount)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(t_3_Sale.amount)) * toInt8(1)) - (SUM(toFloat64(t_3_Sale.amount)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  t_1_Sale AS t_3_Sale
WHERE
  NOT (t_3_Sale.id IS NOT NULL AND if(toTypeName(t_3_Sale.id) LIKE '%Float%' AND CAST(t_3_Sale.id AS Nullable(String)) = '-0', '0', CAST(t_3_Sale.id AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    t_4_F.id AS synalog_k0
  FROM
    synalog_home.F AS t_4_F
  GROUP BY 1) AS synalog_m)))
SELECT
  I.t AS inside,
  O.t AS outside
FROM
  t_0_I AS I, t_2_O AS O;