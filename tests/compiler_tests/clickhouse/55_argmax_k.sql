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

WITH t_3_Score AS (SELECT * FROM (
  
    SELECT
      'A' AS team,
      'p1' AS player,
      10 AS points
   UNION ALL
  
    SELECT
      'A' AS team,
      'p2' AS player,
      30 AS points
   UNION ALL
  
    SELECT
      'A' AS team,
      'p3' AS player,
      20 AS points
   UNION ALL
  
    SELECT
      'B' AS team,
      'p4' AS player,
      50 AS points
   UNION ALL
  
    SELECT
      'B' AS team,
      'p5' AS player,
      40 AS points
  
) AS UNUSED_TABLE_NAME  ),
t_0_TeamLeaders AS (SELECT
  Score.team AS team,
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [if(count() = 0, NULL, arraySlice(arrayMap(t -> t.4, arrayReverseSort(groupArray(tuple(Score.points <> Score.points, if(Score.points <> Score.points, defaultValueOfArgumentType(Score.points), Score.points), Score.player, Score.player)))), 1, 2))]), 1) AS Variant(Array(Nullable(String)))) AS top2,
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [if(count() = 0, NULL, arraySlice(arrayMap(t -> t.4, arraySort(groupArray(tuple(Score.points <> Score.points, if(Score.points <> Score.points, defaultValueOfArgumentType(Score.points), Score.points), Score.player, Score.player)))), 1, 1))]), 1) AS Variant(Array(Nullable(String)))) AS bottom1
FROM
  t_3_Score AS Score
GROUP BY 1)
SELECT
  TeamLeaders.team AS team,
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [TeamLeaders.top2]), 1) AS Variant(Array(Nullable(String)))) AS top2,
  CAST(arrayElement(arrayMap(synalog_c -> if(isNull(synalog_c), NULL, CAST(ifNull(synalog_c, []) AS Array(Nullable(String)))), [TeamLeaders.bottom1]), 1) AS Variant(Array(Nullable(String)))) AS bottom1
FROM
  t_0_TeamLeaders AS TeamLeaders ORDER BY team;