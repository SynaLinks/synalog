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
      1 AS k,
      CAST(CAST(tuple(null) AS Tuple(v Nullable(Float64))) AS Nullable(Tuple(v Nullable(Int64)))) AS r
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(tuple(3) AS Tuple(v Nullable(Int64))) AS r
  
) AS UNUSED_TABLE_NAME  ),
t_1_B AS (SELECT * FROM (
  
    SELECT
      1 AS k
   UNION ALL
  
    SELECT
      2 AS k
  
) AS UNUSED_TABLE_NAME  )
SELECT
  A.k AS k
FROM
  t_0_A AS A, t_1_B AS B
WHERE
  (tupleElement(A.r, 'v') IS null) AND
  (B.k = A.k);