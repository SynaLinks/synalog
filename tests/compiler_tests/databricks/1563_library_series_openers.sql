-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Sequel AS (SELECT * FROM VALUES
  (2, 3),
  (4, 5),
  (8, 9),
  (1, 2)
AS UNUSED_TABLE_NAME(book, next)),
t_1_IsSequel AS (SELECT
  t_2_Sequel.next AS book
FROM
  t_0_Sequel AS t_2_Sequel
GROUP BY 1)
SELECT
  synalog_computed.synalog_v0 AS book
FROM
  (WITH synalog_read0 AS (
    SELECT
      Sequel.book AS synalog_v0
    FROM
      t_0_Sequel AS Sequel
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_1_IsSequel AS IsSequel
    WHERE
      (IsSequel.book = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL)
GROUP BY 1 ORDER BY book NULLS LAST;