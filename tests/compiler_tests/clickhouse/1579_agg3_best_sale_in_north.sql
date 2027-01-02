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
  
) AS UNUSED_TABLE_NAME  )
SELECT
  tupleElement(argMax(tuple(Sale.id), (isNotNull(((((Sale.qty) * (Sale.price)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1)) - ((toFloat64(Sale.qty)) * (toFloat64(Sale.price)))) > 4.6e18, 0), 'integer overflow') /* overflow */)), ifNull(((((Sale.qty) * (Sale.price)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1)) - ((toFloat64(Sale.qty)) * (toFloat64(Sale.price)))) > 4.6e18, 0), 'integer overflow') /* overflow */) <> ((((Sale.qty) * (Sale.price)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1)) - ((toFloat64(Sale.qty)) * (toFloat64(Sale.price)))) > 4.6e18, 0), 'integer overflow') /* overflow */), 0), if(ifNull(((((Sale.qty) * (Sale.price)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1)) - ((toFloat64(Sale.qty)) * (toFloat64(Sale.price)))) > 4.6e18, 0), 'integer overflow') /* overflow */) <> ((((Sale.qty) * (Sale.price)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1)) - ((toFloat64(Sale.qty)) * (toFloat64(Sale.price)))) > 4.6e18, 0), 'integer overflow') /* overflow */), 0), NULL, ((((Sale.qty) * (Sale.price)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1)) - ((toFloat64(Sale.qty)) * (toFloat64(Sale.price)))) > 4.6e18, 0), 'integer overflow') /* overflow */)), isNotNull(Sale.id), Sale.id)), 1) AS id
FROM
  t_1_Sale AS Sale
WHERE
  (Sale.region = 'north');