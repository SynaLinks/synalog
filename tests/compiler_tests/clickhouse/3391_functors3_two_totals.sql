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
t_0_Tt AS (SELECT
  (((SUM(Sale.amount)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(Sale.amount)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(Sale.amount)) * toInt8(1)) - (SUM(toFloat64(Sale.amount)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  t_1_Sale AS Sale
WHERE
  (Sale.product = 'tea')),
t_2_Tc AS (SELECT
  (((SUM(t_3_Sale.amount)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(t_3_Sale.amount)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(t_3_Sale.amount)) * toInt8(1)) - (SUM(toFloat64(t_3_Sale.amount)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  t_1_Sale AS t_3_Sale
WHERE
  (t_3_Sale.product = 'cake'))
SELECT
  Tt.t AS tea,
  Tc.t AS cake
FROM
  t_0_Tt AS Tt, t_2_Tc AS Tc;