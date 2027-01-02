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
t_1_D AS (SELECT * FROM VALUES
  (10, "eng", "paris"),
  (20, "ops", "lyon"),
  (40, "hr", "nice"),
  (null, "temp", "lyon")
AS UNUSED_TABLE_NAME(dept, dname, city))
SELECT * FROM (
  
    SELECT
      E.name AS name,
      D.dname AS dname
    FROM
      t_0_E AS E, t_1_D AS D
    WHERE
      (D.dept = E.dept)
   UNION ALL
  
    SELECT
      synalog_computed.synalog_v0 AS name,
      "none" AS dname
    FROM
      (WITH synalog_read0 AS (
        SELECT
          E.name AS synalog_v0
        FROM
          t_0_E AS E
      )
      SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
      FROM synalog_read0
      LEFT JOIN (
        SELECT
          MIN(1) AS synalog_value,
          synalog_outer.synalog_k0 AS synalog_k0
        FROM
          (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_0_E, t_1_D AS D
        WHERE
          (D.dept = t_0_E.dept) AND
          (synalog_outer.synalog_k0 = t_0_E.name)
        GROUP BY synalog_outer.synalog_k0
      ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
    WHERE
      (synalog_computed.synalog_c0 IS NULL)
  
) AS UNUSED_TABLE_NAME  ORDER BY name NULLS LAST, dname NULLS LAST ;