-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_3_Uses AS (SELECT * FROM VALUES
  ("bike", "frame", 1),
  ("bike", "wheel", 2),
  ("wheel", "rim", 1),
  ("wheel", "spoke", 32),
  ("wheel", "hub", 1),
  ("hub", "bearing", 2),
  ("frame", "tube", 3),
  ("scooter", "wheel", 2),
  ("scooter", "deck", 1)
AS UNUSED_TABLE_NAME(part, component, qty)),
t_2_Part_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      Uses.part AS part
    FROM
      t_3_Uses AS Uses
   UNION ALL
  
    SELECT
      t_4_Uses.component AS part
    FROM
      t_3_Uses AS t_4_Uses
  
) AS UNUSED_TABLE_NAME  ),
t_1_Part AS (SELECT
  Part_MultBodyAggAux.part AS part
FROM
  t_2_Part_MultBodyAggAux AS Part_MultBodyAggAux
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS part
FROM
  (WITH synalog_read0 AS (
    SELECT
      t_0_Part.part AS synalog_v0
    FROM
      t_1_Part AS t_0_Part
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_3_Uses AS t_5_Uses
    WHERE
      (t_5_Uses.component = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL) ORDER BY part NULLS LAST;