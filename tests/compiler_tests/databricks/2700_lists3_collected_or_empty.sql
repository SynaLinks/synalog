-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_3_V AS (SELECT * FROM VALUES
  ("a", 1),
  ("a", 2)
AS UNUSED_TABLE_NAME(g, x)),
t_2_C AS (SELECT
  V.g AS g,
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(COLLECT_LIST(STRUCT(V.x AS v)), s -> s.v) END) AS l
FROM
  t_3_V AS V
GROUP BY 1),
t_5_G AS (SELECT * FROM VALUES
  ("a"),
  ("b")
AS UNUSED_TABLE_NAME(g)),
t_1_L AS (SELECT * FROM (
  
    SELECT
      C.g AS g,
      C.l AS l
    FROM
      t_2_C AS C
   UNION ALL
  
    SELECT
      synalog_computed.synalog_v0 AS g,
      CAST(ARRAY() AS ARRAY<BIGINT>) AS l
    FROM
      (WITH synalog_read0 AS (
        SELECT
          t_4_G.g AS synalog_v0
        FROM
          t_5_G AS t_4_G
      )
      SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read0
      LEFT JOIN (
        SELECT
          MIN(1) AS synalog_value,
          synalog_outer.synalog_k0 AS synalog_k0
        FROM
          (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_2_C AS t_6_C
        WHERE
          (t_6_C.g = synalog_outer.synalog_k0)
        GROUP BY synalog_outer.synalog_k0
      ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
    WHERE
      (synalog_computed.synalog_c0 IS NULL)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.g AS g,
  ARRAY_SIZE(t_0_L.l) AS n
FROM
  t_1_L AS t_0_L ORDER BY g NULLS LAST;