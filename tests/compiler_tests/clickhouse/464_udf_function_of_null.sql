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
      1 AS k,
      null AS x
   UNION ALL
  
    SELECT
      2 AS k,
      2 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_V.k AS k,
  COALESCE(((((t_0_V.x) * (t_0_V.x)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((t_0_V.x) * (t_0_V.x)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((t_0_V.x) * (t_0_V.x)) * toInt8(1)) - ((toFloat64(t_0_V.x)) * (toFloat64(t_0_V.x)))) > 4.6e18, 0), 'integer overflow') /* overflow */), -1) AS v
FROM
  t_1_V AS t_0_V ORDER BY k;