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
  
) AS UNUSED_TABLE_NAME  ),
t_1_Cake AS (SELECT
  t_2_Sale.region AS region
FROM
  t_0_Sale AS t_2_Sale
WHERE
  (t_2_Sale.item = 'cake')
GROUP BY t_2_Sale.region)
SELECT
  Sale.region AS region,
  SUM((CASE WHEN TYPEOF((Sale.qty) * (Sale.price)) = 'real' AND TYPEOF(Sale.qty) = 'integer' AND TYPEOF(Sale.price) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Sale.qty) * (Sale.price) END)) AS revenue
FROM
  t_0_Sale AS Sale
WHERE
  ((SELECT
    MIN(MagicalEntangle(1, x_6.value)) AS synalog_value
  FROM
    t_1_Cake AS Cake, JSON_EACH(JSON_ARRAY(0)) as x_6
  WHERE
    (Cake.region = Sale.region)) IS NULL)
GROUP BY Sale.region;