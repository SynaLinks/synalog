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
      1 AS x
   UNION ALL
  
    SELECT
      null AS x
   UNION ALL
  
    SELECT
      3 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  (((SUM(CASE WHEN (V.x IS null) THEN 0 ELSE 1 END)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(CASE WHEN (V.x IS null) THEN 0 ELSE 1 END)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(CASE WHEN (V.x IS null) THEN 0 ELSE 1 END)) * toInt8(1)) - (SUM(toFloat64(CASE WHEN (V.x IS null) THEN 0 ELSE 1 END)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  t_0_V AS V;