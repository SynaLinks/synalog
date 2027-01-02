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
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.id AS id,
  (((SUM(x_3)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(x_3)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(x_3)) * toInt8(1)) - (SUM(toFloat64(x_3)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS s
FROM
  t_1_L AS t_0_L
  ARRAY JOIN arrayConcat(t_0_L.l) AS x_3
GROUP BY 1 ORDER BY id, s;