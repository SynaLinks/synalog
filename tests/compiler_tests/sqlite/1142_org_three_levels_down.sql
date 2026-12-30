-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_4_Manages AS (SELECT * FROM (
  
    SELECT
      'ceo' AS boss,
      'cto' AS report
   UNION ALL
  
    SELECT
      'ceo' AS boss,
      'cfo' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev1' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'dev2' AS report
   UNION ALL
  
    SELECT
      'cto' AS boss,
      'ops' AS report
   UNION ALL
  
    SELECT
      'cfo' AS boss,
      'acct' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre1' AS report
   UNION ALL
  
    SELECT
      'ops' AS boss,
      'sre2' AS report
   UNION ALL
  
    SELECT
      'dev1' AS boss,
      'intern' AS report
  
) AS UNUSED_TABLE_NAME  ),
t_3_Under_RecursiveCte AS (SELECT * FROM (
  SELECT
    Manages.boss AS boss,
    Manages.report AS report,
    0 AS synalog_step
  FROM
    t_4_Manages AS Manages
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_5_Under_RecursiveCte.boss AS boss,
  t_6_Manages.report AS report,
  (CASE WHEN TYPEOF((t_5_Under_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_5_Under_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_5_Under_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_3_Under_RecursiveCte AS t_5_Under_RecursiveCte, t_4_Manages AS t_6_Manages
WHERE
  (t_5_Under_RecursiveCte.synalog_step < 8) AND
  (t_6_Manages.boss = t_5_Under_RecursiveCte.report)),
t_2_Under AS (SELECT
  Under_RecursiveCte.boss AS boss,
  Under_RecursiveCte.report AS report
FROM
  t_3_Under_RecursiveCte AS Under_RecursiveCte
GROUP BY Under_RecursiveCte.boss, Under_RecursiveCte.report),
t_1_N AS (SELECT
  Under.report AS report,
  SUM(1) AS n
FROM
  t_2_Under AS Under
GROUP BY Under.report)
SELECT
  t_0_N.report AS report
FROM
  t_1_N AS t_0_N
WHERE
  (t_0_N.n >= 3) ORDER BY report NULLS LAST;