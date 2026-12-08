WITH RECURSIVE t_2_E AS (SELECT * FROM (
  
    SELECT
      'a' AS a,
      'b' AS b
   UNION ALL
  
    SELECT
      'b' AS a,
      'c' AS b
   UNION ALL
  
    SELECT
      'x' AS a,
      'y' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_R_RecursiveCte AS (SELECT * FROM (
  SELECT
    'a' AS n,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  E.b AS n,
  ((t_1_R_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_0_R_RecursiveCte AS t_1_R_RecursiveCte, t_2_E AS E
WHERE
  (t_1_R_RecursiveCte.synalog_step < 5) AND
  (E.a = t_1_R_RecursiveCte.n))
SELECT
  R_RecursiveCte.n AS n
FROM
  t_0_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.n ORDER BY n NULLS LAST;