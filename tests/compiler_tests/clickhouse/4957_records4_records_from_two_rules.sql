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
      CAST(tuple('x', arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[1]]), 1)) AS Tuple(a Nullable(String), l Variant(Array(Nullable(Int64))))) AS r
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(tuple(tupleElement(synalog_c, 'a'), arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [tupleElement(synalog_c, 'l')]), 1)) AS Tuple(a Nullable(String), l Variant(Array(Nullable(Int64)))))), [CAST(tuple(null, arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Float64)))), [CAST([] AS Array(Nullable(Float64)))]), 1)) AS Tuple(a Nullable(String), l Variant(Array(Nullable(Float64)))))]), 1) AS Nullable(Tuple(a Nullable(String), l Variant(Array(Nullable(Int64)))))) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_R.k AS k,
  tupleElement(t_0_R.r, 'a') AS a,
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [tupleElement(t_0_R.r, 'l')]), 1) AS n
FROM
  t_1_R AS t_0_R ORDER BY k;