-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET allow_experimental_nullable_tuple_type = 1;
SET transform_null_in = 1;
SET allow_suspicious_types_in_group_by = 1;
SET allow_suspicious_types_in_order_by = 1;

WITH t_2_Score AS (SELECT * FROM (
  
    SELECT
      'Alice' AS player,
      85 AS points
   UNION ALL
  
    SELECT
      'Bob' AS player,
      92 AS points
   UNION ALL
  
    SELECT
      'Charlie' AS player,
      78 AS points
  
) AS UNUSED_TABLE_NAME  ),
t_0_BestPlayer AS (SELECT
  tupleElement(argMax(tuple(Score.player), (isNotNull(Score.points), ifNull(Score.points <> Score.points, 0), if(ifNull(Score.points <> Score.points, 0), NULL, Score.points), isNotNull(Score.player), Score.player)), 1) AS synalog_value
FROM
  t_2_Score AS Score),
t_3_WorstPlayer AS (SELECT
  tupleElement(argMin(tuple(t_4_Score.player), (isNull(t_4_Score.points), ifNull(t_4_Score.points <> t_4_Score.points, 0), if(ifNull(t_4_Score.points <> t_4_Score.points, 0), NULL, t_4_Score.points), isNull(t_4_Score.player), t_4_Score.player)), 1) AS synalog_value
FROM
  t_2_Score AS t_4_Score)
SELECT
  BestPlayer.synalog_value AS best,
  WorstPlayer.synalog_value AS worst
FROM
  t_0_BestPlayer AS BestPlayer, t_3_WorstPlayer AS WorstPlayer;