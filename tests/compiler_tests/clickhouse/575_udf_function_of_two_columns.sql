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
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.a AS a,
  V.b AS b,
  (((((V.a) * (V.a)) + ((V.b) * (V.b))) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((((V.a) * (V.a)) + ((V.b) * (V.b))) * toInt8(1))) < 3.7e19 AND abs(toFloat64((((V.a) * (V.a)) + ((V.b) * (V.b))) * toInt8(1)) - (((toFloat64(V.a)) * (toFloat64(V.a))) + ((toFloat64(V.b)) * (toFloat64(V.b))))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS s
FROM
  t_0_V AS V ORDER BY a;