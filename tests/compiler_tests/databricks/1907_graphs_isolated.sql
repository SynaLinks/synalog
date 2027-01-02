-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Node AS (SELECT * FROM VALUES
  (1),
  (2),
  (3),
  (4),
  (5),
  (6),
  (7),
  (8),
  (9),
  (10),
  (11),
  (12)
AS UNUSED_TABLE_NAME(n)),
t_4_E AS (SELECT * FROM VALUES
  (1, 2),
  (2, 3),
  (3, 1),
  (3, 4),
  (5, 6),
  (6, 7),
  (7, 8),
  (8, 5),
  (9, 10),
  (4, 2)
AS UNUSED_TABLE_NAME(a, b)),
t_3_U_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS a,
      E.b AS b
    FROM
      t_4_E AS E
   UNION ALL
  
    SELECT
      t_5_E.b AS a,
      t_5_E.a AS b
    FROM
      t_4_E AS t_5_E
  
) AS UNUSED_TABLE_NAME  ),
t_2_U AS (SELECT
  U_MultBodyAggAux.a AS a,
  U_MultBodyAggAux.b AS b
FROM
  t_3_U_MultBodyAggAux AS U_MultBodyAggAux
GROUP BY 1, 2),
t_1_Linked AS (SELECT
  U.a AS n
FROM
  t_2_U AS U
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS n
FROM
  (WITH synalog_read0 AS (
    SELECT
      Node.n AS synalog_v0
    FROM
      t_0_Node AS Node
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_1_Linked AS Linked
    WHERE
      (Linked.n = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL) ORDER BY n NULLS LAST;