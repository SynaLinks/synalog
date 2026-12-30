-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_4_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_3_P_RecursiveCte AS (SELECT * FROM (
  SELECT
    E.a AS s,
    E.b AS t,
    0 AS synalog_step
  FROM
    t_4_E AS E
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_5_P_RecursiveCte.s AS s,
  t_6_E.b AS t,
  (CASE WHEN TYPEOF((t_5_P_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_5_P_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_5_P_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_3_P_RecursiveCte AS t_5_P_RecursiveCte, t_4_E AS t_6_E
WHERE
  (t_5_P_RecursiveCte.synalog_step < 5) AND
  (t_6_E.a = t_5_P_RecursiveCte.t)),
t_2_P AS (SELECT
  P_RecursiveCte.s AS s,
  P_RecursiveCte.t AS t
FROM
  t_3_P_RecursiveCte AS P_RecursiveCte
GROUP BY P_RecursiveCte.s, P_RecursiveCte.t),
t_1_L AS (SELECT
  P.s AS s,
  DistinctListAgg(P.t) AS l
FROM
  t_2_P AS P
GROUP BY P.s)
SELECT
  t_0_L.s AS s,
  JSON_ARRAY_LENGTH(t_0_L.l) AS n
FROM
  t_1_L AS t_0_L ORDER BY s NULLS LAST;