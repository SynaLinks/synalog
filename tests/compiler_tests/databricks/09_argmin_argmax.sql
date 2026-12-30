-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_Score AS (SELECT * FROM VALUES
  ("Alice", 85),
  ("Bob", 92),
  ("Charlie", 78)
AS UNUSED_TABLE_NAME(player, points)),
t_0_BestPlayer AS (SELECT
  GET(SORT_ARRAY(COLLECT_LIST(STRUCT(Score.points IS NOT NULL AS known, Score.points AS value, Score.player IS NOT NULL AS some, Score.player AS key, Score.player AS arg)), false), 0).arg AS synalog_value
FROM
  t_2_Score AS Score
HAVING COUNT(*) >= 0),
t_3_WorstPlayer AS (SELECT
  GET(SORT_ARRAY(COLLECT_LIST(STRUCT(t_4_Score.points IS NULL AS missing, t_4_Score.points AS value, t_4_Score.player IS NULL AS none, t_4_Score.player AS key, t_4_Score.player AS arg))), 0).arg AS synalog_value
FROM
  t_2_Score AS t_4_Score
HAVING COUNT(*) >= 0)
SELECT
  BestPlayer.synalog_value AS best,
  WorstPlayer.synalog_value AS worst
FROM
  t_0_BestPlayer AS BestPlayer, t_3_WorstPlayer AS WorstPlayer;