WITH RECURSIVE t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b,
      true AS ok
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b,
      false AS ok
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    1 AS x,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  E.b AS x,
  ((t_1_Reach_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_0_Reach_RecursiveCte AS t_1_Reach_RecursiveCte, t_2_E AS E
WHERE
  (t_1_Reach_RecursiveCte.synalog_step < 5) AND
  (E.a = t_1_Reach_RecursiveCte.x) AND
  (E.ok = true))
SELECT
  Reach_RecursiveCte.x AS x
FROM
  t_0_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte.x ORDER BY x NULLS LAST;