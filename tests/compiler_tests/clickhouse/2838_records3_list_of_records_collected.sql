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

WITH t_2_V AS (SELECT * FROM (
  
    SELECT
      'x' AS g,
      1 AS n
   UNION ALL
  
    SELECT
      'x' AS g,
      2 AS n
   UNION ALL
  
    SELECT
      'y' AS g,
      3 AS n
  
) AS UNUSED_TABLE_NAME  ),
t_1_C AS (SELECT
  V.g AS g,
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(Tuple(n Nullable(Int64)))))), [if(count() = 0, NULL, arrayMap(t -> t.1, groupArray(tuple(CAST(tuple(V.n) AS Tuple(n Nullable(Int64)))))))]), 1) AS Variant(Array(Nullable(Tuple(n Nullable(Int64)))))) AS l
FROM
  t_2_V AS V
GROUP BY 1)
SELECT
  t_0_C.g AS g,
  (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS c
FROM
  t_1_C AS t_0_C
  ARRAY JOIN arrayConcat(t_0_C.l) AS x_3
WHERE
  (tupleElement(x_3, 'n') > 0)
GROUP BY 1 ORDER BY g;