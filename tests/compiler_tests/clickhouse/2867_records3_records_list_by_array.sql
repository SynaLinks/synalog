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

WITH t_8_V AS (SELECT * FROM (
  
    SELECT
      3 AS k,
      'b' AS n
   UNION ALL
  
    SELECT
      1 AS k,
      'c' AS n
   UNION ALL
  
    SELECT
      2 AS k,
      'a' AS n
  
) AS UNUSED_TABLE_NAME  ),
t_5_L AS (SELECT
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Tuple(n Nullable(String)))))), [if(count() = 0, NULL, arrayMap(t -> t.2, arraySort(t -> t.1, groupArray(tuple(V.k, CAST(tuple(V.n) AS Tuple(n Nullable(String))))))))]), 1) AS Variant(Array(Nullable(Tuple(n Nullable(String)))))) AS l
FROM
  t_8_V AS V),
t_0_J AS (SELECT
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [if(count() = 0, NULL, arrayMap(t -> t.2, arraySort(t -> t.1, groupArray(tuple(x_12, tupleElement(arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, (CASE WHEN x_12 < 0 OR x_12 >= length(arrayConcat(synalog_l0)) THEN NULL ELSE arrayElement(arrayConcat(synalog_l0), toInt64(x_12) + 1) END)), [t_4_L.l]), 1), 'n'))))))]), 1) AS Variant(Array(Nullable(String)))) AS s
FROM
  t_5_L AS t_4_L
  ARRAY JOIN arrayMap(x -> toInt64(x), range(toUInt64(greatest(arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_4_L.l]), 1), 0)))) AS x_12)
SELECT
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, arrayStringConcat(arrayConcat(synalog_l0), '-')), [J.s]), 1) AS s
FROM
  t_0_J AS J;