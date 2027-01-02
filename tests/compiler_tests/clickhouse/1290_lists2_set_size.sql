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

WITH t_3_L AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[3, 1, 2]]), 1) AS Variant(Array(Nullable(Int64)))) AS l
   UNION ALL
  
    SELECT
      2 AS id,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [CAST([] AS Array(Nullable(Float64)))]), 1) AS Variant(Array(Nullable(Int64)))) AS l
   UNION ALL
  
    SELECT
      3 AS id,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[5]]), 1) AS Variant(Array(Nullable(Int64)))) AS l
   UNION ALL
  
    SELECT
      4 AS id,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[7, 7, 8, 9]]), 1) AS Variant(Array(Nullable(Int64)))) AS l
  
) AS UNUSED_TABLE_NAME  ),
t_1_All AS (SELECT
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [if(count() = 0, NULL, arraySort(arrayMap(t -> t.1, groupUniqArray(tuple(x_2)))))]), 1) AS Variant(Array(Nullable(Int64)))) AS xs
FROM
  t_3_L AS t_2_L
  ARRAY JOIN arrayConcat(t_2_L.l) AS x_2)
SELECT
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_0_All.xs]), 1) AS n
FROM
  t_1_All AS t_0_All;