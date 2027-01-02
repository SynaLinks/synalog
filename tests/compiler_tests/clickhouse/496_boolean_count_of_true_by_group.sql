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

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'a' AS g,
      5 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      6 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      7 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  (((SUM(CASE WHEN (V.x > 4) THEN 1 ELSE 0 END)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(CASE WHEN (V.x > 4) THEN 1 ELSE 0 END)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(CASE WHEN (V.x > 4) THEN 1 ELSE 0 END)) * toInt8(1)) - (SUM(toFloat64(CASE WHEN (V.x > 4) THEN 1 ELSE 0 END)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  t_0_V AS V
GROUP BY 1 ORDER BY g;