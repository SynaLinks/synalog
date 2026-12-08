WITH RECURSIVE t_2_E AS (SELECT * FROM (
  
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
t_0_P_RecursiveCte AS (SELECT * FROM (
  SELECT
    1 AS n,
    0 AS h,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  E.b AS n,
  ((t_1_P_RecursiveCte.h) + (1)) AS h,
  ((t_1_P_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_0_P_RecursiveCte AS t_1_P_RecursiveCte, t_2_E AS E
WHERE
  (t_1_P_RecursiveCte.synalog_step < 5) AND
  (E.a = t_1_P_RecursiveCte.n))
SELECT
  P_RecursiveCte.n AS n,
  P_RecursiveCte.h AS h
FROM
  t_0_P_RecursiveCte AS P_RecursiveCte
GROUP BY P_RecursiveCte.n, P_RecursiveCte.h ORDER BY h NULLS LAST;