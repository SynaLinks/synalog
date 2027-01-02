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

WITH t_0_R AS (SELECT * FROM (
  
    SELECT
      'a' AS "group",
      1 AS v
   UNION ALL
  
    SELECT
      'a' AS "group",
      2 AS v
   UNION ALL
  
    SELECT
      'b' AS "group",
      4 AS v
  
) AS UNUSED_TABLE_NAME  )
SELECT
  R."group" AS "group",
  (((SUM(R.v)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(R.v)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(R.v)) * toInt8(1)) - (SUM(toFloat64(R.v)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS total
FROM
  t_0_R AS R
GROUP BY 1 ORDER BY "group";