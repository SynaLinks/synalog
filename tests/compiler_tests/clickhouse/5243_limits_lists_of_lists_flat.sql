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
  x_5 AS x
FROM
  t_1_L AS t_0_L
  ARRAY JOIN t_0_L.l AS x_4
  ARRAY JOIN x_4 AS x_5 ORDER BY i, x;