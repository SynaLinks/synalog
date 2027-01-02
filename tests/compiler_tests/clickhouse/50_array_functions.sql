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

WITH t_1_Lists AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[1, 2]]), 1) AS Variant(Array(Nullable(Int64)))) AS a,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[3, 4]]), 1) AS Variant(Array(Nullable(Int64)))) AS b
   UNION ALL
  
    SELECT
      2 AS id,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[5]]), 1) AS Variant(Array(Nullable(Int64)))) AS a,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[6, 7, 8]]), 1) AS Variant(Array(Nullable(Int64)))) AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_Concatenated AS (SELECT
  Lists.id AS id,
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [arrayElement(arrayMap((synalog_l0, synalog_l1) -> if(isNull(synalog_l0) OR isNull(synalog_l1), NULL, arrayConcat(arrayConcat(synalog_l0), arrayConcat(synalog_l1))), [CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [Lists.a]), 1) AS Variant(Array(Nullable(Int64))))]), 1) AS Variant(Array(Nullable(Int64))))], [CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [Lists.b]), 1) AS Variant(Array(Nullable(Int64))))]), 1) AS Variant(Array(Nullable(Int64))))]), 1)]), 1) AS total_size,
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, (CASE WHEN 0 < 0 OR 0 >= length(arrayConcat(synalog_l0)) THEN NULL ELSE arrayElement(arrayConcat(synalog_l0), toInt64(0) + 1) END)), [arrayElement(arrayMap((synalog_l0, synalog_l1) -> if(isNull(synalog_l0) OR isNull(synalog_l1), NULL, arrayConcat(arrayConcat(synalog_l0), arrayConcat(synalog_l1))), [CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [Lists.a]), 1) AS Variant(Array(Nullable(Int64))))]), 1) AS Variant(Array(Nullable(Int64))))], [CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [Lists.b]), 1) AS Variant(Array(Nullable(Int64))))]), 1) AS Variant(Array(Nullable(Int64))))]), 1)]), 1) AS head
FROM
  t_1_Lists AS Lists)
SELECT
  Concatenated.id AS id,
  Concatenated.total_size AS total_size,
  Concatenated.head AS head
FROM
  t_0_Concatenated AS Concatenated ORDER BY id;