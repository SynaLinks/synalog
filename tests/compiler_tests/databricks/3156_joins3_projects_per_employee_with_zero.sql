-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_E AS (SELECT * FROM VALUES
  (1, "ann", 10, null),
  (2, "bob", 10, 1),
  (3, "cid", 20, 1),
  (4, "dee", null, 2),
  (5, "eve", 30, 3),
  (6, "fay", 20, null)
AS UNUSED_TABLE_NAME(id, name, dept, boss)),
t_1_Pr AS (SELECT * FROM VALUES
  (100, 10),
  (101, 10),
  (102, 20),
  (103, 50)
AS UNUSED_TABLE_NAME(pid, dept))
SELECT
  synalog_computed.synalog_v0 AS name,
  COALESCE(synalog_computed.synalog_c0, 0) AS n
FROM
  (WITH synalog_read0 AS (
    SELECT
      E.name AS synalog_v0,
      E.dept AS synalog_v1
    FROM
      t_0_E AS E
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      SUM(1) AS synalog_value,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, t_1_Pr AS Pr
    WHERE
      (Pr.dept = synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed ORDER BY name NULLS LAST, n NULLS LAST;