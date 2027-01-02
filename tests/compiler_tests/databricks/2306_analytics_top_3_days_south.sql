-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_S AS (SELECT * FROM VALUES
  ("north", 1, 5),
  ("north", 2, 8),
  ("north", 3, 3),
  ("north", 5, 9),
  ("north", 6, 1),
  ("south", 1, 7),
  ("south", 2, 7),
  ("south", 4, 2),
  ("south", 5, 6),
  ("east", 2, 4),
  ("east", 3, 11),
  ("east", 4, 6),
  ("east", 5, 10),
  ("east", 7, 3)
AS UNUSED_TABLE_NAME(r, d, v)),
t_3_Better_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      t_4_S.d AS d,
      1 AS n
    FROM
      t_1_S AS t_4_S, t_1_S AS t_5_S
    WHERE
      (t_5_S.v > t_4_S.v) AND
      (t_4_S.r = "south") AND
      (t_5_S.r = "south")
   UNION ALL
  
    SELECT
      t_6_S.d AS d,
      1 AS n
    FROM
      t_1_S AS t_6_S, t_1_S AS t_7_S
    WHERE
      (t_7_S.d < t_6_S.d) AND
      (t_6_S.r = "south") AND
      (t_7_S.r = "south") AND
      (t_7_S.v = t_6_S.v)
  
) AS UNUSED_TABLE_NAME  ),
t_2_Better AS (SELECT
  Better_MultBodyAggAux.d AS d,
  SUM(Better_MultBodyAggAux.n) AS n
FROM
  t_3_Better_MultBodyAggAux AS Better_MultBodyAggAux
GROUP BY 1),
t_0_Q_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      synalog_computed.synalog_v0 AS d,
      synalog_computed.synalog_v1 AS v
    FROM
      (WITH synalog_read0 AS (
        SELECT
          S.d AS synalog_v0,
          S.v AS synalog_v1
        FROM
          t_1_S AS S
        WHERE
          (S.r = "south")
      )
      SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read0
      LEFT JOIN (
        SELECT
          MIN(1) AS synalog_value,
          synalog_outer.synalog_k0 AS synalog_k0
        FROM
          (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_2_Better AS Better
        WHERE
          (Better.d = synalog_outer.synalog_k0)
        GROUP BY synalog_outer.synalog_k0
      ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
    WHERE
      (synalog_computed.synalog_c0 IS NULL)
   UNION ALL
  
    SELECT
      t_8_S.d AS d,
      t_8_S.v AS v
    FROM
      t_1_S AS t_8_S, t_2_Better AS t_9_Better
    WHERE
      (t_9_Better.n < 3) AND
      (t_8_S.r = "south") AND
      (t_9_Better.d = t_8_S.d)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Q_MultBodyAggAux.d AS d,
  Q_MultBodyAggAux.v AS v
FROM
  t_0_Q_MultBodyAggAux AS Q_MultBodyAggAux
GROUP BY 1, 2 ORDER BY d NULLS LAST, v NULLS LAST;