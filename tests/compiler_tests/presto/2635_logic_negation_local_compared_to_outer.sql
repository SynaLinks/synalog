-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      0 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      5 AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  synalog_computed.synalog_v0 AS x
FROM
  (WITH synalog_read0 AS (
    SELECT
      x_4 AS synalog_v0
    FROM
      UNNEST(TRANSFORM(ARRAY[1, 2], synalog_e -> ROW(synalog_e))) as pushkin(x_4)
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_h0 AS synalog_h0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, JSON_FORMAT(CAST(ARRAY[if(synalog_v0 = 0, abs(synalog_v0), synalog_v0)] AS JSON)) AS synalog_h0 FROM synalog_read0) AS synalog_outer, t_0_E AS E
    WHERE
      (E.b < synalog_outer.synalog_k0) AND
      (E.a = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_h0
  ) AS synalog_s0 ON synalog_s0.synalog_h0 = JSON_FORMAT(CAST(ARRAY[if(synalog_read0.synalog_v0 = 0, abs(synalog_read0.synalog_v0), synalog_read0.synalog_v0)] AS JSON))) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL);