-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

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
  Sale.id AS id,
  CASE WHEN ((CASE WHEN TYPEOF((Sale.qty) * (Sale.price)) = 'real' AND TYPEOF(Sale.qty) = 'integer' AND TYPEOF(Sale.price) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Sale.qty) * (Sale.price) END) >= 100) THEN (CASE WHEN TYPEOF(((Sale.qty) * (Sale.price)) * (0.9)) = 'real' AND TYPEOF((Sale.qty) * (Sale.price)) = 'real' AND TYPEOF(Sale.qty) = 'integer' AND TYPEOF(Sale.price) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((Sale.qty) * (Sale.price)) * (0.9) END) ELSE (CASE WHEN TYPEOF((Sale.qty) * (Sale.price)) = 'real' AND TYPEOF(Sale.qty) = 'integer' AND TYPEOF(Sale.price) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Sale.qty) * (Sale.price) END) END AS t
FROM
  t_0_Sale AS Sale ORDER BY id NULLS LAST, t NULLS LAST;