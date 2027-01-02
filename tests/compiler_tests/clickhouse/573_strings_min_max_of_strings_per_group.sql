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

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS g,
      'cat' AS s
   UNION ALL
  
    SELECT
      1 AS g,
      'ant' AS s
   UNION ALL
  
    SELECT
      1 AS g,
      'bee' AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  MIN(V.s) AS lo,
  MAX(V.s) AS hi
FROM
  t_0_V AS V
GROUP BY 1;