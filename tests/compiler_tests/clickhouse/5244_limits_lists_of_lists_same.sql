-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      [[1, 2], [3]] AS l
   UNION ALL
  
    SELECT
      2 AS i,
      [[3], [1]] AS l
   UNION ALL
  
    SELECT
      3 AS i,
      [[7]] AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.i AS i,
  4 AS j
FROM
  t_1_L AS t_0_L
WHERE
  (t_0_L.l = [[1, 2], [3]]);