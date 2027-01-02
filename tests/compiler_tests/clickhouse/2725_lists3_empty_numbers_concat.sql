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

WITH t_0_F AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[3, 4]]), 1) AS Variant(Array(Nullable(Int64)))) AS l
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [CAST([] AS Array(Nullable(Float64)))]), 1) AS Variant(Array(Nullable(Int64)))) AS l
   UNION ALL
  
    SELECT
      3 AS k,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[5]]), 1) AS Variant(Array(Nullable(Int64)))) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  F.k AS k,
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [arrayElement(arrayMap((synalog_l0, synalog_l1) -> if(isNull(synalog_l0) OR isNull(synalog_l1), NULL, arrayConcat(arrayConcat(synalog_l0), arrayConcat(synalog_l1))), [CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [F.l]), 1) AS Variant(Array(Nullable(Int64))))]), 1) AS Variant(Array(Nullable(Int64))))], [CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[9]]), 1) AS Variant(Array(Nullable(Int64))))]), 1) AS Variant(Array(Nullable(Int64))))]), 1)]), 1) AS n
FROM
  t_0_F AS F ORDER BY k;