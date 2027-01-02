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

WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      toFloat64(7) AS x,
      0 AS z
   UNION ALL
  
    SELECT
      2 AS id,
      toFloat64(0) AS x,
      0 AS z
   UNION ALL
  
    SELECT
      3 AS id,
      7.5 AS x,
      2 AS z
   UNION ALL
  
    SELECT
      4 AS id,
      -7.5 AS x,
      2 AS z
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_V.id AS id,
  if(t_0_V.z = 0, NULL, toInt64(trunc(t_0_V.x / if(t_0_V.z = 0, 1, t_0_V.z)))) AS v
FROM
  t_1_V AS t_0_V ORDER BY id;