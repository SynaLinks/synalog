-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_2_Node AS (SELECT * FROM (
  
    SELECT
      1 AS n
   UNION ALL
  
    SELECT
      2 AS n
   UNION ALL
  
    SELECT
      3 AS n
   UNION ALL
  
    SELECT
      4 AS n
   UNION ALL
  
    SELECT
      5 AS n
   UNION ALL
  
    SELECT
      6 AS n
   UNION ALL
  
    SELECT
      7 AS n
   UNION ALL
  
    SELECT
      8 AS n
   UNION ALL
  
    SELECT
      9 AS n
   UNION ALL
  
    SELECT
      10 AS n
   UNION ALL
  
    SELECT
      11 AS n
   UNION ALL
  
    SELECT
      12 AS n
  
) AS UNUSED_TABLE_NAME  ),
t_7_E AS (SELECT * FROM (
  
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
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
   UNION ALL
  
    SELECT
      5 AS a,
      6 AS b
   UNION ALL
  
    SELECT
      6 AS a,
      7 AS b
   UNION ALL
  
    SELECT
      7 AS a,
      8 AS b
   UNION ALL
  
    SELECT
      8 AS a,
      5 AS b
   UNION ALL
  
    SELECT
      9 AS a,
      10 AS b
   UNION ALL
  
    SELECT
      4 AS a,
      2 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_6_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_7_E AS E
   UNION ALL
  
    SELECT
      t_8_E.b AS a,
      t_8_E.a AS b
    FROM
      t_7_E AS t_8_E
  
) AS UNUSED_TABLE_NAME  ),
t_5_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_6_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY U_MultBodyAggAux.a, U_MultBodyAggAux.b),
t_4_Conn_RecursiveCte AS (SELECT * FROM (
  SELECT
    U.a AS a,
    U.b AS b,
    0 AS synalog_step
  FROM
    t_5_U AS U
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_9_Conn_RecursiveCte.a AS a,
  t_10_U.b AS b,
  (CASE WHEN TYPEOF((t_9_Conn_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_9_Conn_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_9_Conn_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_4_Conn_RecursiveCte AS t_9_Conn_RecursiveCte, t_5_U AS t_10_U
WHERE
  (t_9_Conn_RecursiveCte.synalog_step < 12) AND
  (t_10_U.a = t_9_Conn_RecursiveCte.b)),
t_3_Conn AS (SELECT
  Conn_RecursiveCte.a AS a,
  Conn_RecursiveCte.b AS b
FROM
  t_4_Conn_RecursiveCte AS Conn_RecursiveCte
GROUP BY Conn_RecursiveCte.a, Conn_RecursiveCte.b),
t_1_Comp_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      Node.n AS n,
      Conn.b AS c
    FROM
      t_2_Node AS Node, t_3_Conn AS Conn
    WHERE
      (Conn.a = Node.n)
   UNION ALL
  
    SELECT
      t_14_Node.n AS n,
      t_14_Node.n AS c
    FROM
      t_2_Node AS t_14_Node
  
) AS UNUSED_TABLE_NAME  ),
t_0_Comp AS (SELECT
  Comp_MultBodyAggAux.n AS n,
  MIN(Comp_MultBodyAggAux.c) AS c
FROM
  t_1_Comp_MultBodyAggAux AS Comp_MultBodyAggAux
GROUP BY Comp_MultBodyAggAux.n)
SELECT
  Comp.c AS c,
  SUM(1) AS size
FROM
  t_0_Comp AS Comp
GROUP BY Comp.c ORDER BY c NULLS LAST, size NULLS LAST;