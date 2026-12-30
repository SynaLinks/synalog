-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_V AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      7 AS x
   UNION ALL
  
    SELECT
      2 AS id,
      -7 AS x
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
      0 AS x
   UNION ALL
  
    SELECT
      6 AS id,
      3 AS x
   UNION ALL
  
    SELECT
      7 AS id,
      0.125 AS x
   UNION ALL
  
    SELECT
      8 AS id,
      1000000 AS x
   UNION ALL
  
    SELECT
      9 AS id,
      -0.75 AS x
   UNION ALL
  
    SELECT
      10 AS id,
      12.345 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_1_M AS (SELECT
  AVG(V.x) AS m,
  AVG((CASE WHEN TYPEOF((V.x) * (V.x)) = 'real' AND TYPEOF(V.x) = 'integer' AND TYPEOF(V.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (V.x) * (V.x) END)) AS m2
FROM
  t_2_V AS V)
SELECT
  t_0_M.m AS mean,
  (CASE WHEN TYPEOF((t_0_M.m2) - ((POW(t_0_M.m, 2)))) = 'real' AND TYPEOF(t_0_M.m2) = 'integer' AND TYPEOF((POW(t_0_M.m, 2))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_0_M.m2) - ((POW(t_0_M.m, 2))) END) AS var
FROM
  t_1_M AS t_0_M;