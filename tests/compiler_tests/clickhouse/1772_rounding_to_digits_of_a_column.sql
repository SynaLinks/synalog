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

WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      'a' AS k,
      1 AS x
   UNION ALL
  
    SELECT
      'b' AS k,
      2 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_2_T AS (SELECT
  (((SUM(t_3_V.x)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(t_3_V.x)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(t_3_V.x)) * toInt8(1)) - (SUM(toFloat64(t_3_V.x)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  t_1_V AS t_3_V)
SELECT
  V.k AS k,
  arrayElement(arrayMap(synalog_v -> (CASE WHEN synalog_v IS NULL OR 2 IS NULL THEN NULL WHEN CAST(synalog_v AS Float64) = 0 THEN CAST(synalog_v AS Float64) WHEN FLOOR(LOG10(ABS(CAST(synalog_v AS Float64)))) - 14 + 2 >= 0 THEN (CASE WHEN CAST(synalog_v AS Float64) < 0 THEN -1 ELSE 1 END) * FLOOR(ABS(CAST(synalog_v AS Float64)) / POWER(10, FLOOR(LOG10(ABS(CAST(synalog_v AS Float64)))) - 14) + 0.5) * POWER(10, FLOOR(LOG10(ABS(CAST(synalog_v AS Float64)))) - 14) + 0 ELSE (CASE WHEN CAST(synalog_v AS Float64) < 0 THEN -1 ELSE 1 END) * FLOOR(ABS(CAST(synalog_v AS Float64)) * POWER(10, 2) + 0.5 + 0.5 * POWER(10, FLOOR(LOG10(ABS(CAST(synalog_v AS Float64)))) - 14 + 2)) / POWER(10, 2) + 0 END), [((100) * ((toFloat64(V.x) / NULLIF(t_0_T.t, 0))))]), 1) AS pct
FROM
  t_1_V AS V, t_2_T AS t_0_T ORDER BY k;