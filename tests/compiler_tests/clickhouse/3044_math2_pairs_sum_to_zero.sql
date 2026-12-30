-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET transform_null_in = 1;

WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      toFloat64(7) AS x
   UNION ALL
  
    SELECT
      2 AS id,
      toFloat64(-7) AS x
   UNION ALL
  
    SELECT
      3 AS id,
      2.5 AS x
   UNION ALL
  
    SELECT
      4 AS id,
      -2.5 AS x
   UNION ALL
  
    SELECT
      5 AS id,
      toFloat64(0) AS x
   UNION ALL
  
    SELECT
      6 AS id,
      toFloat64(3) AS x
   UNION ALL
  
    SELECT
      7 AS id,
      0.125 AS x
   UNION ALL
  
    SELECT
      8 AS id,
      toFloat64(1000000) AS x
   UNION ALL
  
    SELECT
      9 AS id,
      -0.75 AS x
   UNION ALL
  
    SELECT
      10 AS id,
      12.345 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.id AS a,
  t_0_V.id AS b
FROM
  t_1_V AS V, t_1_V AS t_0_V
WHERE
  (V.id < t_0_V.id) AND
  (((((V.x) + (t_0_V.x)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64(((V.x) + (t_0_V.x)) * toInt8(1))) < 3.7e19 AND abs(toFloat64(((V.x) + (t_0_V.x)) * toInt8(1)) - ((toFloat64(V.x)) + (toFloat64(t_0_V.x)))) > 4.6e18, 0), 'integer overflow') /* overflow */) = 0) ORDER BY a;