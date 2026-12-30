-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_3_Edge AS (SELECT * FROM (
  
    SELECT
      'a' AS x,
      'b' AS y
   UNION ALL
  
    SELECT
      'b' AS x,
      'c' AS y
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    'a' AS x,
    'a' AS y,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_2_Reach_RecursiveCte.x AS x,
  Edge.y AS y,
  (CASE WHEN TYPEOF((t_2_Reach_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_2_Reach_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_2_Reach_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Reach_RecursiveCte AS t_2_Reach_RecursiveCte, t_3_Edge AS Edge
WHERE
  (t_2_Reach_RecursiveCte.synalog_step < 10) AND
  (Edge.x = t_2_Reach_RecursiveCte.y)),
t_0_Reach AS (SELECT
  Reach_RecursiveCte.x AS x,
  Reach_RecursiveCte.y AS y
FROM
  t_1_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte.x, Reach_RecursiveCte.y)
SELECT
  x_3.value AS n
FROM
  JSON_EACH(JSON_ARRAY('a', 'b', 'c', 'e')) as x_3
WHERE
  ((SELECT
    MIN(MagicalEntangle(1, x_7.value)) AS synalog_value
  FROM
    t_0_Reach AS Reach, JSON_EACH(JSON_ARRAY(0)) as x_7
  WHERE
    (Reach.x = 'a') AND
    (Reach.y = x_3.value)) IS NULL) ORDER BY n NULLS LAST;