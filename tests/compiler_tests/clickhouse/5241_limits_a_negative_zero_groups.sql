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

WITH t_2_F AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      0.0 AS x
   UNION ALL
  
    SELECT
      2 AS i,
      -0.0 AS x
   UNION ALL
  
    SELECT
      3 AS i,
      ((0.0) * (-1)) AS x
  
) AS UNUSED_TABLE_NAME  ),
t_1_Group AS (SELECT
  if(F.x = 0, abs(F.x), F.x) AS x,
  (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  t_2_F AS F
GROUP BY 1)
SELECT
  t_0_Group.n AS n
FROM
  t_1_Group AS t_0_Group;