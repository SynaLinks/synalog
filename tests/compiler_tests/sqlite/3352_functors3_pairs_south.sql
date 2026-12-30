-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_Sale AS (SELECT * FROM (
  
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
  Sale.id AS a,
  t_1_Sale.id AS b
FROM
  t_2_Sale AS Sale, t_2_Sale AS t_1_Sale
WHERE
  (Sale.id < t_1_Sale.id) AND
  ((CASE WHEN TYPEOF((Sale.amount) + (t_1_Sale.amount)) = 'real' AND TYPEOF(Sale.amount) = 'integer' AND TYPEOF(t_1_Sale.amount) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Sale.amount) + (t_1_Sale.amount) END) > 200) AND
  (Sale.region = 'south') AND
  (t_1_Sale.region = 'south') ORDER BY a NULLS LAST, b NULLS LAST;