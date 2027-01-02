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

WITH t_0_S AS (SELECT * FROM (
  
    SELECT
      'north' AS r,
      1 AS d,
      5 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      2 AS d,
      8 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      3 AS d,
      3 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      5 AS d,
      9 AS v
   UNION ALL
  
    SELECT
      'north' AS r,
      6 AS d,
      1 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      1 AS d,
      7 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      2 AS d,
      7 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      4 AS d,
      2 AS v
   UNION ALL
  
    SELECT
      'south' AS r,
      5 AS d,
      6 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      2 AS d,
      4 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      3 AS d,
      11 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      4 AS d,
      6 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      5 AS d,
      10 AS v
   UNION ALL
  
    SELECT
      'east' AS r,
      7 AS d,
      3 AS v
  
) AS UNUSED_TABLE_NAME  ),
t_2_Better_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      t_3_S.d AS d,
      1 AS n
    FROM
      t_0_S AS t_3_S, t_0_S AS t_4_S
    WHERE
      (t_4_S.v > t_3_S.v) AND
      (t_3_S.r = 'north') AND
      (t_4_S.r = 'north')
   UNION ALL
  
    SELECT
      t_5_S.d AS d,
      1 AS n
    FROM
      t_0_S AS t_5_S, t_0_S AS t_6_S
    WHERE
      (t_6_S.d < t_5_S.d) AND
      (t_5_S.r = 'north') AND
      (t_6_S.r = 'north') AND
      (t_6_S.v = t_5_S.v)
  
) AS UNUSED_TABLE_NAME  ),
t_1_Better AS (SELECT
  Better_MultBodyAggAux.d AS d,
  (((SUM(Better_MultBodyAggAux.n)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(Better_MultBodyAggAux.n)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(Better_MultBodyAggAux.n)) * toInt8(1)) - (SUM(toFloat64(Better_MultBodyAggAux.n)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  t_2_Better_MultBodyAggAux AS Better_MultBodyAggAux
GROUP BY 1)
SELECT
  S.d AS d,
  S.v AS v
FROM
  t_0_S AS S, t_1_Better AS Better
WHERE
  (S.r = 'north') AND
  (Better.d = S.d) AND
  (Better.n = 1);