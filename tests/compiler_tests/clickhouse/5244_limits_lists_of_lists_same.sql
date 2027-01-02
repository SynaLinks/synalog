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

WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(arrayMap(synalog_e0 -> if(isNull(synalog_e0), NULL, CAST(ifNull(synalog_e0, []) AS Array(Nullable(Int64)))), arrayConcat(synalog_c)) AS Array(Variant(Array(Nullable(Int64)))))), [[CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[1, 2]]), 1) AS Variant(Array(Nullable(Int64)))), CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[3]]), 1) AS Variant(Array(Nullable(Int64))))]]), 1) AS Variant(Array(Variant(Array(Nullable(Int64)))))) AS l
   UNION ALL
  
    SELECT
      2 AS i,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(arrayMap(synalog_e0 -> if(isNull(synalog_e0), NULL, CAST(ifNull(synalog_e0, []) AS Array(Nullable(Int64)))), arrayConcat(synalog_c)) AS Array(Variant(Array(Nullable(Int64)))))), [[CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[3]]), 1) AS Variant(Array(Nullable(Int64)))), CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[1]]), 1) AS Variant(Array(Nullable(Int64))))]]), 1) AS Variant(Array(Variant(Array(Nullable(Int64)))))) AS l
   UNION ALL
  
    SELECT
      3 AS i,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(arrayMap(synalog_e0 -> if(isNull(synalog_e0), NULL, CAST(ifNull(synalog_e0, []) AS Array(Nullable(Int64)))), arrayConcat(synalog_c)) AS Array(Variant(Array(Nullable(Int64)))))), [[CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[7]]), 1) AS Variant(Array(Nullable(Int64))))]]), 1) AS Variant(Array(Variant(Array(Nullable(Int64)))))) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.i AS i,
  4 AS j
FROM
  t_1_L AS t_0_L
WHERE
  (arrayElement(arrayMap((synalog_l0, synalog_l1) -> if(isNull(synalog_l0) OR isNull(synalog_l1), NULL, arrayConcat(synalog_l0) = arrayConcat(synalog_l1)), [CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(arrayMap(synalog_e0 -> if(isNull(synalog_e0), NULL, CAST(ifNull(synalog_e0, []) AS Array(Nullable(Int64)))), arrayConcat(synalog_c)) AS Array(Variant(Array(Nullable(Int64)))))), [t_0_L.l]), 1) AS Variant(Array(Variant(Array(Nullable(Int64))))))], [CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(arrayMap(synalog_e0 -> if(isNull(synalog_e0), NULL, CAST(ifNull(synalog_e0, []) AS Array(Nullable(Int64)))), arrayConcat(synalog_c)) AS Array(Variant(Array(Nullable(Int64)))))), [[CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[1, 2]]), 1) AS Variant(Array(Nullable(Int64)))), CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Int64)))), [[3]]), 1) AS Variant(Array(Nullable(Int64))))]]), 1) AS Variant(Array(Variant(Array(Nullable(Int64))))))]), 1));