-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_0_Sale AS (SELECT * FROM (
  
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
  (((SUM(CASE WHEN (((((Sale.qty) * (Sale.price)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1)) - ((toFloat64(Sale.qty)) * (toFloat64(Sale.price)))) > 4.6e18, 0), 'integer overflow') /* overflow */) >= 100) THEN (((((Sale.qty) * (Sale.price)) * (0.9)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((Sale.qty) * (Sale.price)) * (0.9)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((Sale.qty) * (Sale.price)) * (0.9)) * toInt8(1)) - (((toFloat64(Sale.qty)) * (toFloat64(Sale.price))) * (toFloat64(0.9)))) > 4.6e18, 0), 'integer overflow') /* overflow */) ELSE toFloat64(((((Sale.qty) * (Sale.price)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1)) - ((toFloat64(Sale.qty)) * (toFloat64(Sale.price)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) END)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(CASE WHEN (((((Sale.qty) * (Sale.price)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1)) - ((toFloat64(Sale.qty)) * (toFloat64(Sale.price)))) > 4.6e18, 0), 'integer overflow') /* overflow */) >= 100) THEN (((((Sale.qty) * (Sale.price)) * (0.9)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((Sale.qty) * (Sale.price)) * (0.9)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((Sale.qty) * (Sale.price)) * (0.9)) * toInt8(1)) - (((toFloat64(Sale.qty)) * (toFloat64(Sale.price))) * (toFloat64(0.9)))) > 4.6e18, 0), 'integer overflow') /* overflow */) ELSE toFloat64(((((Sale.qty) * (Sale.price)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1)) - ((toFloat64(Sale.qty)) * (toFloat64(Sale.price)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) END)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(CASE WHEN (((((Sale.qty) * (Sale.price)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1)) - ((toFloat64(Sale.qty)) * (toFloat64(Sale.price)))) > 4.6e18, 0), 'integer overflow') /* overflow */) >= 100) THEN (((((Sale.qty) * (Sale.price)) * (0.9)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((Sale.qty) * (Sale.price)) * (0.9)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((Sale.qty) * (Sale.price)) * (0.9)) * toInt8(1)) - (((toFloat64(Sale.qty)) * (toFloat64(Sale.price))) * (toFloat64(0.9)))) > 4.6e18, 0), 'integer overflow') /* overflow */) ELSE toFloat64(((((Sale.qty) * (Sale.price)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1)) - ((toFloat64(Sale.qty)) * (toFloat64(Sale.price)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) END)) * toInt8(1)) - (SUM(toFloat64(CASE WHEN (((((Sale.qty) * (Sale.price)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1)) - ((toFloat64(Sale.qty)) * (toFloat64(Sale.price)))) > 4.6e18, 0), 'integer overflow') /* overflow */) >= 100) THEN (((((Sale.qty) * (Sale.price)) * (0.9)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((Sale.qty) * (Sale.price)) * (0.9)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((Sale.qty) * (Sale.price)) * (0.9)) * toInt8(1)) - (((toFloat64(Sale.qty)) * (toFloat64(Sale.price))) * (toFloat64(0.9)))) > 4.6e18, 0), 'integer overflow') /* overflow */) ELSE toFloat64(((((Sale.qty) * (Sale.price)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((Sale.qty) * (Sale.price)) * toInt8(1)) - ((toFloat64(Sale.qty)) * (toFloat64(Sale.price)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) END)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS s
FROM
  t_0_Sale AS Sale;