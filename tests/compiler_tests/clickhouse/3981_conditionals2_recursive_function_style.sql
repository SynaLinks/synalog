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

WITH t_0_W AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      2 AS x
   UNION ALL
  
    SELECT
      2 AS k,
      3 AS x
   UNION ALL
  
    SELECT
      3 AS k,
      3 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  W.k AS k,
  CASE WHEN (W.k = 3) THEN ((((W.x) * (2)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((W.x) * (2)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((W.x) * (2)) * toInt8(1)) - ((toFloat64(W.x)) * (toFloat64(2)))) > 4.6e18, 0), 'integer overflow') /* overflow */) ELSE ((((W.x) * (W.x)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((W.x) * (W.x)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((W.x) * (W.x)) * toInt8(1)) - ((toFloat64(W.x)) * (toFloat64(W.x)))) > 4.6e18, 0), 'integer overflow') /* overflow */) END AS v
FROM
  t_0_W AS W ORDER BY k;