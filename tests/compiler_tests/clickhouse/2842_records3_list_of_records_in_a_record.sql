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
      CAST(tuple('a', arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Tuple(v Nullable(Int64)))))), [[CAST(tuple(1) AS Tuple(v Nullable(Int64))), CAST(tuple(2) AS Tuple(v Nullable(Int64)))]]), 1)) AS Tuple(name Nullable(String), xs Variant(Array(Nullable(Tuple(v Nullable(Int64))))))) AS r
   UNION ALL
  
    SELECT
      CAST(tuple('b', arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Tuple(v Nullable(Int64)))))), [[CAST(tuple(5) AS Tuple(v Nullable(Int64)))]]), 1)) AS Tuple(name Nullable(String), xs Variant(Array(Nullable(Tuple(v Nullable(Int64))))))) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  tupleElement(t_0_R.r, 'name') AS name,
  tupleElement(x_1, 'v') AS v
FROM
  t_1_R AS t_0_R
  ARRAY JOIN arrayConcat(tupleElement(t_0_R.r, 'xs')) AS x_1 ORDER BY name, v;