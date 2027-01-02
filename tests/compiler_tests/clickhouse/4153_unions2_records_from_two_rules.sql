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

WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(tuple(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [tupleElement(synalog_c, 'l')]), 1), tupleElement(synalog_c, 'n')) AS Tuple(l Variant(Array(Nullable(Int64))), n Nullable(String)))), [CAST(tuple(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Float64)))), [CAST([] AS Array(Nullable(Float64)))]), 1), 'a') AS Tuple(l Variant(Array(Nullable(Float64))), n Nullable(String)))]), 1) AS Nullable(Tuple(l Variant(Array(Nullable(Int64))), n Nullable(String)))) AS r
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(tuple(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[7, 8]]), 1), 'b') AS Tuple(l Variant(Array(Nullable(Int64))), n Nullable(String))) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_R.k AS k,
  tupleElement(t_0_R.r, 'n') AS n,
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [tupleElement(t_0_R.r, 'l')]), 1) AS c
FROM
  t_1_R AS t_0_R ORDER BY k;