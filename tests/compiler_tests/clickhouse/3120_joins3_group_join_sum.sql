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

WITH t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'a' AS g,
      10 AS v
   UNION ALL
  
    SELECT
      2 AS id,
      'a' AS g,
      20 AS v
   UNION ALL
  
    SELECT
      3 AS id,
      'b' AS g,
      null AS v
   UNION ALL
  
    SELECT
      4 AS id,
      null AS g,
      5 AS v
  
) AS UNUSED_TABLE_NAME  ),
t_1_S AS (SELECT
  E.g AS g,
  (((SUM(E.v)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(E.v)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(E.v)) * toInt8(1)) - (SUM(toFloat64(E.v)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS s
FROM
  t_2_E AS E
GROUP BY 1),
t_3_F AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      1 AS w
   UNION ALL
  
    SELECT
      'b' AS g,
      2 AS w
   UNION ALL
  
    SELECT
      null AS g,
      3 AS w
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_S.g AS g,
  t_0_S.s AS s,
  F.w AS w
FROM
  t_1_S AS t_0_S, t_3_F AS F
WHERE
  (F.g = t_0_S.g) ORDER BY g;