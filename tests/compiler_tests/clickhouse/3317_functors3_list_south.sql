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

DROP TABLE IF EXISTS synalog_home.R;
CREATE TABLE synalog_home.R ENGINE = Memory AS WITH t_0_Sale AS (SELECT * FROM (
  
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
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [if(count() = 0, NULL, arrayMap(t -> t.1, groupArray(tuple(Sale.amount))))]), 1) AS Variant(Array(Nullable(Int64)))) AS l
FROM
  t_0_Sale AS Sale
WHERE
  (Sale.region = 'south');

-- Interacting with table synalog_home.R

WITH t_1_T AS (SELECT
  (((SUM(x_4)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(x_4)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(x_4)) * toInt8(1)) - (SUM(toFloat64(x_4)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  synalog_home.R AS t_2_R
  ARRAY JOIN arrayConcat(t_2_R.l) AS x_4)
SELECT
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [R.l]), 1) AS n,
  t_0_T.t AS t
FROM
  synalog_home.R AS R, t_1_T AS t_0_T;