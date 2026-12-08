WITH RECURSIVE t_2_Edge AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      1 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT
    1 AS x
) AS UNUSED_TABLE_NAME
UNION
SELECT
  Edge.b AS x
FROM
  t_0_Reach_RecursiveCte AS t_1_Reach_RecursiveCte, t_2_Edge AS Edge
WHERE
  (Edge.a = t_1_Reach_RecursiveCte.x))
SELECT
  Reach_RecursiveCte.x AS x
FROM
  t_0_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte.x ORDER BY x NULLS LAST;