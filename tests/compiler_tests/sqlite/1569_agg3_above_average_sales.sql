-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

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
  AVG((CASE WHEN TYPEOF((t_3_Sale.qty) * (t_3_Sale.price)) = 'real' AND TYPEOF(t_3_Sale.qty) = 'integer' AND TYPEOF(t_3_Sale.price) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_Sale.qty) * (t_3_Sale.price) END)) AS a
FROM
  t_1_Sale AS t_3_Sale)
SELECT
  Sale.id AS id
FROM
  t_1_Sale AS Sale, t_2_A AS t_0_A
WHERE
  ((CASE WHEN TYPEOF((Sale.qty) * (Sale.price)) = 'real' AND TYPEOF(Sale.qty) = 'integer' AND TYPEOF(Sale.price) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Sale.qty) * (Sale.price) END) > t_0_A.a) ORDER BY id NULLS LAST;