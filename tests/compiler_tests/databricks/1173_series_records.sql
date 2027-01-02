-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Reading AS (SELECT * FROM VALUES
  (1, 10),
  (2, 12),
  (3, 11),
  (4, 15),
  (5, 18),
  (6, 18),
  (7, 14),
  (8, 20),
  (9, 25),
  (10, 22),
  (11, 22),
  (12, 30)
AS UNUSED_TABLE_NAME(day, value)),
t_1_Beaten AS (SELECT
  t_2_Reading.day AS day
FROM
  t_0_Reading AS t_2_Reading, t_0_Reading AS t_3_Reading
WHERE
  (t_3_Reading.day < t_2_Reading.day) AND
  (t_3_Reading.value >= t_2_Reading.value)
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS day
FROM
  (WITH synalog_read0 AS (
    SELECT
      Reading.day AS synalog_v0
    FROM
      t_0_Reading AS Reading
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_1_Beaten AS Beaten
    WHERE
      (Beaten.day = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL) ORDER BY day NULLS LAST;