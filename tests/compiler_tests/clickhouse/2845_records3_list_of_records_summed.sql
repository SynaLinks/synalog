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

WITH t_1_T AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Tuple(n Nullable(String), v Nullable(Int64)))))), [[CAST(tuple('a', 1) AS Tuple(n Nullable(String), v Nullable(Int64))), CAST(tuple('b', 2) AS Tuple(n Nullable(String), v Nullable(Int64)))]]), 1) AS Variant(Array(Nullable(Tuple(n Nullable(String), v Nullable(Int64)))))) AS l
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Tuple(n Nullable(String), v Nullable(Int64)))))), [[CAST(tuple('c', 3) AS Tuple(n Nullable(String), v Nullable(Int64)))]]), 1) AS Variant(Array(Nullable(Tuple(n Nullable(String), v Nullable(Int64)))))) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_T.k AS k,
  (((SUM(tupleElement(x_3, 'v'))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(tupleElement(x_3, 'v'))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(tupleElement(x_3, 'v'))) * toInt8(1)) - (SUM(toFloat64(tupleElement(x_3, 'v'))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  t_1_T AS t_0_T
  ARRAY JOIN arrayConcat(t_0_T.l) AS x_3
GROUP BY 1 ORDER BY k;