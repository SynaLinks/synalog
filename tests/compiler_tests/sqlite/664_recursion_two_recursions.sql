WITH RECURSIVE t_3_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_R_RecursiveCte AS (SELECT * FROM (
  SELECT
    1 AS x,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  E.b AS x,
  ((t_2_R_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_1_R_RecursiveCte AS t_2_R_RecursiveCte, t_3_E AS E
WHERE
  (t_2_R_RecursiveCte.synalog_step < 5) AND
  (E.a = t_2_R_RecursiveCte.x)),
t_0_R AS (SELECT
  R_RecursiveCte.x AS x
FROM
  t_1_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.x),
t_5_S_RecursiveCte AS (SELECT * FROM (
  SELECT
    3 AS x,
    0 AS synalog_step
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_7_E.a AS x,
  ((t_6_S_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_5_S_RecursiveCte AS t_6_S_RecursiveCte, t_3_E AS t_7_E
WHERE
  (t_6_S_RecursiveCte.synalog_step < 5) AND
  (t_7_E.b = t_6_S_RecursiveCte.x)),
t_4_S AS (SELECT
  S_RecursiveCte.x AS x
FROM
  t_5_S_RecursiveCte AS S_RecursiveCte
GROUP BY S_RecursiveCte.x)
SELECT
  R.x AS x
FROM
  t_0_R AS R, t_4_S AS S
WHERE
  (R.x > 2) AND
  (S.x = R.x);