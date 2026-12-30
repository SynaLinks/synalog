-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_4_N AS (SELECT * FROM VALUES
  (1, "x"),
  (2, "y"),
  (3, "z")
AS UNUSED_TABLE_NAME(n, s)),
t_1_A AS (SELECT
  GET(SORT_ARRAY(COLLECT_LIST(STRUCT(t_2_N.n IS NOT NULL AS known, t_2_N.n AS value, STRUCT(t_2_N.n AS n, t_2_N.s AS s) IS NOT NULL AS some, STRUCT(STRUCT(t_2_N.n AS n, t_2_N.s AS s) IS NULL, STRUCT(STRUCT(t_2_N.n AS n, t_2_N.s AS s).n IS NULL, COALESCE(STRUCT(t_2_N.n AS n, t_2_N.s AS s).n, 0)), STRUCT(STRUCT(t_2_N.n AS n, t_2_N.s AS s).s IS NULL, COALESCE(STRUCT(t_2_N.n AS n, t_2_N.s AS s).s, ''))) AS key, STRUCT(t_2_N.n AS n, t_2_N.s AS s) AS arg)), false), 0).arg AS best
FROM
  t_4_N AS t_2_N
HAVING COUNT(*) >= 0)
SELECT
  t_0_A.best.s AS s
FROM
  t_1_A AS t_0_A;