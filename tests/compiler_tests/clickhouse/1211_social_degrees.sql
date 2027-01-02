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

WITH t_1_Follows AS (SELECT * FROM (
  
    SELECT
      'ann' AS a,
      'bob' AS b
   UNION ALL
  
    SELECT
      'bob' AS a,
      'ann' AS b
   UNION ALL
  
    SELECT
      'ann' AS a,
      'cat' AS b
   UNION ALL
  
    SELECT
      'cat' AS a,
      'dan' AS b
   UNION ALL
  
    SELECT
      'dan' AS a,
      'cat' AS b
   UNION ALL
  
    SELECT
      'bob' AS a,
      'cat' AS b
   UNION ALL
  
    SELECT
      'eve' AS a,
      'ann' AS b
   UNION ALL
  
    SELECT
      'eve' AS a,
      'bob' AS b
   UNION ALL
  
    SELECT
      'eve' AS a,
      'cat' AS b
   UNION ALL
  
    SELECT
      'dan' AS a,
      'eve' AS b
   UNION ALL
  
    SELECT
      'fay' AS a,
      'cat' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_D_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      Follows.b AS u,
      1 AS followers,
      0 AS following
    FROM
      t_1_Follows AS Follows
   UNION ALL
  
    SELECT
      t_2_Follows.a AS u,
      0 AS followers,
      1 AS following
    FROM
      t_1_Follows AS t_2_Follows
  
) AS UNUSED_TABLE_NAME  )
SELECT
  D_MultBodyAggAux.u AS u,
  (((SUM(D_MultBodyAggAux.followers)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(D_MultBodyAggAux.followers)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(D_MultBodyAggAux.followers)) * toInt8(1)) - (SUM(toFloat64(D_MultBodyAggAux.followers)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS followers,
  (((SUM(D_MultBodyAggAux.following)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(D_MultBodyAggAux.following)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(D_MultBodyAggAux.following)) * toInt8(1)) - (SUM(toFloat64(D_MultBodyAggAux.following)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS following
FROM
  t_0_D_MultBodyAggAux AS D_MultBodyAggAux
GROUP BY 1 ORDER BY u, followers, following;