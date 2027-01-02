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
      CAST(tuple(1, 'a') AS Tuple(k Nullable(Int64), s Nullable(String))) AS r
   UNION ALL
  
    SELECT
      CAST(tuple(2, 'b') AS Tuple(k Nullable(Int64), s Nullable(String))) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  tupleElement(V.r, 's') AS s
FROM
  t_0_V AS V
WHERE
  (tupleElement(V.r, 'k') > 1);