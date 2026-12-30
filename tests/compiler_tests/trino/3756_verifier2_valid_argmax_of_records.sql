-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_4_N AS (SELECT * FROM (
  
    SELECT
      1 AS n,
      'x' AS s
   UNION ALL
  
    SELECT
      2 AS n,
      'y' AS s
   UNION ALL
  
    SELECT
      3 AS n,
      'z' AS s
  
) AS UNUSED_TABLE_NAME  ),
t_1_A AS (SELECT
  (ARRAY_AGG(CAST(ROW(t_2_N.n, t_2_N.s) AS ROW(n double, s varchar)) order by t_2_N.n desc, IF(CAST(ROW(t_2_N.n, t_2_N.s) AS ROW(n double, s varchar)) IS NULL, NULL, ROW(CAST(ROW(t_2_N.n, t_2_N.s) AS ROW(n double, s varchar)) IS NULL, ROW(CAST(ROW(t_2_N.n, t_2_N.s) AS ROW(n double, s varchar)).n IS NULL, COALESCE(CAST(ROW(t_2_N.n, t_2_N.s) AS ROW(n double, s varchar)).n <> CAST(ROW(t_2_N.n, t_2_N.s) AS ROW(n double, s varchar)).n, false), CASE WHEN CAST(ROW(t_2_N.n, t_2_N.s) AS ROW(n double, s varchar)).n = CAST(ROW(t_2_N.n, t_2_N.s) AS ROW(n double, s varchar)).n THEN CAST(ROW(t_2_N.n, t_2_N.s) AS ROW(n double, s varchar)).n ELSE 0 END), ROW(CAST(ROW(t_2_N.n, t_2_N.s) AS ROW(n double, s varchar)).s IS NULL, COALESCE(CAST(ROW(t_2_N.n, t_2_N.s) AS ROW(n double, s varchar)).s, '')))) desc))[1] AS best
FROM
  t_4_N AS t_2_N)
SELECT
  t_0_A.best.s AS s
FROM
  t_1_A AS t_0_A;