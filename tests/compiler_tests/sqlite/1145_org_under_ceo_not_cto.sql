-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_Manages AS (SELECT * FROM (
  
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
t_1_Under_RecursiveCte AS (SELECT * FROM (
  SELECT
    Manages.boss AS boss,
    Manages.report AS report,
    0 AS synalog_step
  FROM
    t_2_Manages AS Manages
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_3_Under_RecursiveCte.boss AS boss,
  t_4_Manages.report AS report,
  (CASE WHEN TYPEOF((t_3_Under_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_3_Under_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_3_Under_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Under_RecursiveCte AS t_3_Under_RecursiveCte, t_2_Manages AS t_4_Manages
WHERE
  (t_3_Under_RecursiveCte.synalog_step < 8) AND
  (t_4_Manages.boss = t_3_Under_RecursiveCte.report)),
t_0_Under AS (SELECT
  Under_RecursiveCte.boss AS boss,
  Under_RecursiveCte.report AS report
FROM
  t_1_Under_RecursiveCte AS Under_RecursiveCte
GROUP BY Under_RecursiveCte.boss, Under_RecursiveCte.report)
SELECT
  Under.report AS report
FROM
  t_0_Under AS Under
WHERE
  ((SELECT
    MIN(MagicalEntangle(1, x_27.value)) AS synalog_value
  FROM
    t_0_Under AS t_5_Under, JSON_EACH(JSON_ARRAY(0)) as x_27
  WHERE
    (t_5_Under.boss = 'cto') AND
    (t_5_Under.report = Under.report)) IS NULL) AND
  (Under.boss = 'ceo') ORDER BY report NULLS LAST;