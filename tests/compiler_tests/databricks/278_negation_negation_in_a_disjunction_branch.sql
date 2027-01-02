-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Banned AS (SELECT * FROM VALUES
  (2),
  (3)
AS UNUSED_TABLE_NAME(x)),
t_0_Out_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      synalog_computed.synalog_v0 AS x
    FROM
      (WITH synalog_read0 AS (
        SELECT
          x_5 AS synalog_v0
        FROM
          LATERAL (SELECT explode(ARRAY(1, 2, 3)) AS x_5) AS pushkin
      )
      SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read0
      LEFT JOIN (
        SELECT
          MIN(1) AS synalog_value,
          synalog_outer.synalog_k0 AS synalog_k0
        FROM
          (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_1_Banned AS Banned
        WHERE
          (Banned.x = synalog_outer.synalog_k0)
        GROUP BY synalog_outer.synalog_k0
      ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
    WHERE
      (synalog_computed.synalog_c0 IS NULL)
   UNION ALL
  
    SELECT
      3 AS x
    FROM
      LATERAL (SELECT explode(ARRAY(1, 2, 3)) AS x_10) AS pushkin
    WHERE
      (x_10 = 3)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Out_MultBodyAggAux.x AS x
FROM
  t_0_Out_MultBodyAggAux AS Out_MultBodyAggAux
GROUP BY 1 ORDER BY x NULLS LAST;