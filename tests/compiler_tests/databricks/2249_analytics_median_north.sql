-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_4_S AS (SELECT * FROM VALUES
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
t_5_N AS (SELECT
  SUM(1) AS n
FROM
  t_4_S AS t_7_S
WHERE
  (t_7_S.r = "north")
HAVING COUNT(*) >= 0),
t_9_Before_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      t_12_S.d AS d,
      t_13_S.d AS e
    FROM
      t_4_S AS t_12_S, t_4_S AS t_13_S
    WHERE
      (t_13_S.v < t_12_S.v) AND
      (t_12_S.r = "north") AND
      (t_13_S.r = "north")
   UNION ALL
  
    SELECT
      t_16_S.d AS d,
      t_17_S.d AS e
    FROM
      t_4_S AS t_16_S, t_4_S AS t_17_S
    WHERE
      (t_17_S.d < t_16_S.d) AND
      (t_17_S.v = t_16_S.v) AND
      (t_16_S.r = "north") AND
      (t_17_S.r = "north")
  
) AS UNUSED_TABLE_NAME  ),
t_8_Before AS (SELECT
  Before_MultBodyAggAux.d AS d,
  Before_MultBodyAggAux.e AS e
FROM
  t_9_Before_MultBodyAggAux AS Before_MultBodyAggAux
GROUP BY 1, 2),
t_0_Mid AS (SELECT * FROM (
  
    SELECT
      synalog_computed.synalog_v1 AS v
    FROM
      (WITH synalog_read0 AS (
        SELECT
          S.d AS synalog_v0,
          S.v AS synalog_v1,
          t_2_N.n AS synalog_v2
        FROM
          t_4_S AS S, t_5_N AS t_2_N
        WHERE
          (S.r = "north")
      )
      SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_read0.synalog_v2 AS synalog_v2, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read0
      LEFT JOIN (
        SELECT
          SUM(1) AS synalog_value,
          synalog_outer.synalog_k0 AS synalog_k0
        FROM
          (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_8_Before AS Before
        WHERE
          (Before.d = synalog_outer.synalog_k0)
        GROUP BY synalog_outer.synalog_k0
      ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
    WHERE
      (((((2) * (COALESCE(synalog_computed.synalog_c0, 0)))) + (1)) = synalog_computed.synalog_v2)
   UNION ALL
  
    SELECT
      synalog_computed.synalog_v2 AS v
    FROM
      (WITH synalog_read0 AS (
        SELECT
          t_19_N.n AS synalog_v0,
          t_21_S.d AS synalog_v1,
          t_21_S.v AS synalog_v2
        FROM
          t_4_S AS t_21_S, t_5_N AS t_19_N
        WHERE
          (t_21_S.r = "north")
      )
      SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_read0.synalog_v2 AS synalog_v2, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read0
      LEFT JOIN (
        SELECT
          SUM(1) AS synalog_value,
          synalog_outer.synalog_k1 AS synalog_k1
        FROM
          (SELECT DISTINCT synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, t_8_Before AS t_24_Before
        WHERE
          (t_24_Before.d = synalog_outer.synalog_k1)
        GROUP BY synalog_outer.synalog_k1
      ) AS synalog_s0 ON synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
    WHERE
      (((2) * (COALESCE(synalog_computed.synalog_c0, 0))) = synalog_computed.synalog_v0)
   UNION ALL
  
    SELECT
      synalog_computed.synalog_v2 AS v
    FROM
      (WITH synalog_read0 AS (
        SELECT
          t_35_N.n AS synalog_v0,
          t_37_S.d AS synalog_v1,
          t_37_S.v AS synalog_v2
        FROM
          t_4_S AS t_37_S, t_5_N AS t_35_N
        WHERE
          (t_37_S.r = "north")
      )
      SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_read0.synalog_v2 AS synalog_v2, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read0
      LEFT JOIN (
        SELECT
          SUM(1) AS synalog_value,
          synalog_outer.synalog_k1 AS synalog_k1
        FROM
          (SELECT DISTINCT synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, t_8_Before AS t_38_Before
        WHERE
          (t_38_Before.d = synalog_outer.synalog_k1)
        GROUP BY synalog_outer.synalog_k1
      ) AS synalog_s0 ON synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
    WHERE
      (((((2) * (COALESCE(synalog_computed.synalog_c0, 0)))) + (2)) = synalog_computed.synalog_v0)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  AVG(CAST(Mid.v AS DOUBLE)) AS m
FROM
  t_0_Mid AS Mid
HAVING COUNT(*) >= 0;