-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_3_Manages AS (SELECT * FROM (
  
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
t_2_Under_RecursiveCte AS (SELECT * FROM (
  SELECT
    Manages.boss AS boss,
    Manages.report AS report,
    0 AS synalog_step
  FROM
    t_3_Manages AS Manages
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_4_Under_RecursiveCte.boss AS boss,
  t_5_Manages.report AS report,
  (CASE WHEN TYPEOF((t_4_Under_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_4_Under_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_4_Under_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_2_Under_RecursiveCte AS t_4_Under_RecursiveCte, t_3_Manages AS t_5_Manages
WHERE
  (t_4_Under_RecursiveCte.synalog_step < 8) AND
  (t_5_Manages.boss = t_4_Under_RecursiveCte.report)),
t_1_Under AS (SELECT
  Under_RecursiveCte.boss AS boss,
  Under_RecursiveCte.report AS report
FROM
  t_2_Under_RecursiveCte AS Under_RecursiveCte
GROUP BY Under_RecursiveCte.boss, Under_RecursiveCte.report)
SELECT
  Under.boss AS boss
FROM
  t_1_Under AS Under, t_1_Under AS t_0_Under
WHERE
  (Under.report = 'sre1') AND
  (t_0_Under.boss = Under.boss) AND
  (t_0_Under.report = 'intern') ORDER BY boss NULLS LAST;