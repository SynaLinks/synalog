-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_5_A AS (SELECT * FROM VALUES
  (1),
  (2),
  (3),
  (4),
  (5),
  (6)
AS UNUSED_TABLE_NAME(x)),
t_6_B AS (SELECT * FROM VALUES
  (4),
  (5),
  (6),
  (7),
  (8)
AS UNUSED_TABLE_NAME(x)),
t_4_L_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      "a" AS src,
      A.x AS l
    FROM
      t_5_A AS A
    WHERE
      (A.x <= 4)
   UNION ALL
  
    SELECT
      "b" AS src,
      B.x AS l
    FROM
      t_6_B AS B
    WHERE
      (B.x <= 4)
  
) AS UNUSED_TABLE_NAME  ),
t_3_L AS (SELECT
  L_MultBodyAggAux.src AS src,
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(COLLECT_LIST(STRUCT(L_MultBodyAggAux.l AS v)), s -> s.v) END) AS l
FROM
  t_4_L_MultBodyAggAux AS L_MultBodyAggAux
GROUP BY 1),
t_7_M AS (SELECT * FROM VALUES
  ("a", CAST(ARRAY() AS ARRAY<DOUBLE>)),
  ("b", CAST(ARRAY() AS ARRAY<DOUBLE>))
AS UNUSED_TABLE_NAME(src, l)),
t_1_All AS (SELECT * FROM (
  
    SELECT
      t_2_L.src AS src,
      t_2_L.l AS l
    FROM
      t_3_L AS t_2_L
   UNION ALL
  
    SELECT
      synalog_computed.synalog_v0 AS src,
      synalog_computed.synalog_v1 AS l
    FROM
      (WITH synalog_read0 AS (
        SELECT
          M.src AS synalog_v0,
          M.l AS synalog_v1
        FROM
          t_7_M AS M
      )
      SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read0
      LEFT JOIN (
        SELECT
          MIN(1) AS synalog_value,
          synalog_outer.synalog_k0 AS synalog_k0
        FROM
          (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_3_L AS t_8_L
        WHERE
          (t_8_L.src = synalog_outer.synalog_k0)
        GROUP BY synalog_outer.synalog_k0
      ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
    WHERE
      (synalog_computed.synalog_c0 IS NULL)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_All.src AS src,
  ARRAY_SIZE(t_0_All.l) AS n
FROM
  t_1_All AS t_0_All ORDER BY src NULLS LAST;