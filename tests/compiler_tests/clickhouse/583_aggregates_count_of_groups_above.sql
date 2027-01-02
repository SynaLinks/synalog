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
      'a' AS g,
      5 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'c' AS g,
      9 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_S AS (SELECT
  V.g AS g,
  (((SUM(V.x)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(V.x)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(V.x)) * toInt8(1)) - (SUM(toFloat64(V.x)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS t
FROM
  t_1_V AS V
GROUP BY 1)
SELECT
  (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  t_0_S AS S
WHERE
  (S.t > 2);