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

WITH t_0_A AS (SELECT * FROM (
  
    SELECT
      2 AS k,
      'y' AS v
   UNION ALL
  
    SELECT
      1 AS k,
      'x' AS v
  
) AS UNUSED_TABLE_NAME  )
SELECT
  A.k AS k,
  A.v AS v
FROM
  t_0_A AS A
  ARRAY JOIN [1, 2] AS x_6
WHERE
  (A.k = x_6) ORDER BY k LIMIT 1;