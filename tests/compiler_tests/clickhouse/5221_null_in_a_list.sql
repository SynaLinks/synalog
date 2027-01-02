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

WITH t_0_Value AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      1 AS x
   UNION ALL
  
    SELECT
      2 AS id,
      2 AS x
   UNION ALL
  
    SELECT
      3 AS id,
      ((((null) + (1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((null) + (1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((null) + (1)) * toInt8(1)) - ((toFloat64(null)) + (toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Value.id AS id,
  Value.x AS x,
  CASE WHEN (if(isNull(Value.x), null, has([2, null], Value.x))) THEN 1 ELSE 0 END AS found,
  CASE WHEN NOT (if(isNull(Value.x), null, has([2, null], Value.x))) THEN 1 ELSE 0 END AS missing
FROM
  t_0_Value AS Value ORDER BY id;