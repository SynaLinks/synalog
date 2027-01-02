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

WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Tuple(n Nullable(String), v Nullable(Int64)))))), [[CAST(tuple('a', 1) AS Tuple(n Nullable(String), v Nullable(Int64))), CAST(tuple('b', 2) AS Tuple(n Nullable(String), v Nullable(Int64)))]]), 1) AS Variant(Array(Nullable(Tuple(n Nullable(String), v Nullable(Int64)))))) AS l
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Tuple(n Nullable(String), v Nullable(Int64)))))), [[CAST(tuple('c', 3) AS Tuple(n Nullable(String), v Nullable(Int64)))]]), 1) AS Variant(Array(Nullable(Tuple(n Nullable(String), v Nullable(Int64)))))) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  T.k AS k,
  tupleElement(x_3, 'n') AS n,
  tupleElement(x_3, 'v') AS v
FROM
  t_0_T AS T
  ARRAY JOIN arrayConcat(T.l) AS x_3 ORDER BY k, n;