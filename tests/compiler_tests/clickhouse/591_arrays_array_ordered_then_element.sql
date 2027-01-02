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

WITH t_5_V AS (SELECT * FROM (
  
    SELECT
      3 AS k,
      'c' AS v
   UNION ALL
  
    SELECT
      1 AS k,
      'a' AS v
   UNION ALL
  
    SELECT
      2 AS k,
      'b' AS v
  
) AS UNUSED_TABLE_NAME  ),
t_1_L AS (SELECT
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [if(count() = 0, NULL, arrayMap(t -> t.2, arraySort(t -> t.1, groupArray(tuple(t_2_V.k, t_2_V.v)))))]), 1) AS Variant(Array(Nullable(String)))) AS l
FROM
  t_5_V AS t_2_V)
SELECT
  arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, (CASE WHEN ((((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_0_L.l]), 1)) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_0_L.l]), 1)) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_0_L.l]), 1)) - (1)) * toInt8(1)) - ((toFloat64(arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_0_L.l]), 1))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) < 0 OR ((((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_0_L.l]), 1)) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_0_L.l]), 1)) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_0_L.l]), 1)) - (1)) * toInt8(1)) - ((toFloat64(arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_0_L.l]), 1))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) >= length(arrayConcat(synalog_l0)) THEN NULL ELSE arrayElement(arrayConcat(synalog_l0), toInt64(((((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_0_L.l]), 1)) - (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_0_L.l]), 1)) - (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_0_L.l]), 1)) - (1)) * toInt8(1)) - ((toFloat64(arrayElement(arrayMap((synalog_l0) -> if(isNull(synalog_l0), NULL, toInt64(length(arrayConcat(synalog_l0)))), [t_0_L.l]), 1))) - (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */)) + 1) END)), [t_0_L.l]), 1) AS last
FROM
  t_1_L AS t_0_L;