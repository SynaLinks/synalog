-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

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
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Sale.id AS id
FROM
  t_1_Sale AS Sale, t_1_Sale AS t_0_Sale
WHERE
  ((SELECT
    MIN(MagicalEntangle(1, x_17.value)) AS synalog_value
  FROM
    t_1_Sale AS t_2_Sale, JSON_EACH(JSON_ARRAY(0)) as x_17
  WHERE
    (t_2_Sale.amount < 60) AND
    (Sale.id = t_2_Sale.id)) IS NULL) AND
  (t_0_Sale.id = Sale.id) AND
  (Sale.region = 'south') AND
  (t_0_Sale.product = 'cake') ORDER BY id NULLS LAST;