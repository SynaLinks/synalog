-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_Score AS (SELECT * FROM (
  
    SELECT
      "Alice" AS player,
      85 AS points
   UNION ALL
  
    SELECT
      "Bob" AS player,
      92 AS points
   UNION ALL
  
    SELECT
      "Charlie" AS player,
      78 AS points
  
) AS UNUSED_TABLE_NAME  ),
t_0_BestPlayer AS (SELECT
  ARRAY_AGG(Score.player order by Score.points != Score.points desc, [Score.points][offset(0)] desc, Score.player != Score.player desc, [Score.player][offset(0)] desc limit 1)[OFFSET(0)] AS synalog_value
FROM
  t_2_Score AS Score),
t_3_WorstPlayer AS (SELECT
  ARRAY_AGG(t_4_Score.player order by t_4_Score.points = t_4_Score.points desc, [t_4_Score.points][offset(0)], t_4_Score.player = t_4_Score.player desc, [t_4_Score.player][offset(0)] limit 1)[OFFSET(0)] AS synalog_value
FROM
  t_2_Score AS t_4_Score)
SELECT
  BestPlayer.synalog_value AS best,
  WorstPlayer.synalog_value AS worst
FROM
  t_0_BestPlayer AS BestPlayer, t_3_WorstPlayer AS WorstPlayer;