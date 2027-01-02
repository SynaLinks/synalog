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

WITH t_3_T AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      0 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      3 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_1_M AS (SELECT
  t_2_T.g AS g,
  MIN(t_2_T.x) AS m
FROM
  t_3_T AS t_2_T
GROUP BY 1),
t_4_S AS (SELECT
  t_5_T.g AS g,
  (((SUM(t_5_T.x)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(t_5_T.x)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(t_5_T.x)) * toInt8(1)) - (SUM(toFloat64(t_5_T.x)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  t_3_T AS t_5_T
GROUP BY 1)
SELECT
  t_0_M.g AS g,
  (toFloat64(t_0_M.m) / NULLIF(S.t, 0)) AS share
FROM
  t_1_M AS t_0_M, t_4_S AS S
WHERE
  (S.g = t_0_M.g) ORDER BY g;