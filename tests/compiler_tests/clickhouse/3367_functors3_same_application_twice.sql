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
CREATE TABLE synalog_home.F ENGINE = Memory AS WITH t_0_Sale AS (SELECT * FROM (
  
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
  Sale.id AS id,
  Sale.amount AS amount
FROM
  t_0_Sale AS Sale
WHERE
  (Sale.product = 'tea');

-- Interacting with table synalog_home.F

WITH t_0_R1 AS (SELECT
  (((SUM(F.amount)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(F.amount)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(F.amount)) * toInt8(1)) - (SUM(toFloat64(F.amount)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  synalog_home.F AS F),
t_1_R2 AS (SELECT
  (((SUM(t_2_F.amount)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(t_2_F.amount)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(t_2_F.amount)) * toInt8(1)) - (SUM(toFloat64(t_2_F.amount)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  synalog_home.F AS t_2_F)
SELECT
  1 AS x
FROM
  t_0_R1 AS R1, t_1_R2 AS R2
WHERE
  (R1.t = R2.t);