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
      'tea' AS item,
      4 AS qty,
      30 AS price
   UNION ALL
  
    SELECT
      2 AS id,
      'north' AS region,
      'coffee' AS item,
      2 AS qty,
      50 AS price
   UNION ALL
  
    SELECT
      3 AS id,
      'south' AS region,
      'tea' AS item,
      6 AS qty,
      30 AS price
   UNION ALL
  
    SELECT
      4 AS id,
      'south' AS region,
      'cake' AS item,
      1 AS qty,
      80 AS price
   UNION ALL
  
    SELECT
      5 AS id,
      'east' AS region,
      'coffee' AS item,
      5 AS qty,
      50 AS price
   UNION ALL
  
    SELECT
      6 AS id,
      'east' AS region,
      'tea' AS item,
      2 AS qty,
      30 AS price
   UNION ALL
  
    SELECT
      7 AS id,
      'north' AS region,
      'cake' AS item,
      3 AS qty,
      80 AS price
   UNION ALL
  
    SELECT
      8 AS id,
      'west' AS region,
      'coffee' AS item,
      4 AS qty,
      50 AS price
   UNION ALL
  
    SELECT
      9 AS id,
      'south' AS region,
      'coffee' AS item,
      3 AS qty,
      50 AS price
   UNION ALL
  
    SELECT
      10 AS id,
      'east' AS region,
      'cake' AS item,
      3 AS qty,
      80 AS price
  
) AS UNUSED_TABLE_NAME  ),
t_2_A AS (SELECT
  AVG(((((t_3_Sale.qty) * (t_3_Sale.price)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_3_Sale.qty) * (t_3_Sale.price)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_3_Sale.qty) * (t_3_Sale.price)) * toInt8(1)) - ((toFloat64(t_3_Sale.qty)) * (toFloat64(t_3_Sale.price)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) AS a
FROM
  t_1_Sale AS t_3_Sale)
SELECT
  Sale.id AS id
FROM
  t_1_Sale AS Sale, t_2_A AS t_0_A
WHERE
  (((((Sale.qty) * (Sale.price)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1)) - ((toFloat64(Sale.qty)) * (toFloat64(Sale.price)))) > 4.6e18, 0), 'integer overflow') /* overflow */) > t_0_A.a) ORDER BY id;