-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Person AS (SELECT * FROM VALUES
  (1, "Ann", "red", 34, true),
  (2, "Bob", "red", null, false),
  (3, "Cid", "blue", 52, true),
  (4, "Dee", "blue", 23, false),
  (5, "Eve", "green", 41, null),
  (6, "Fay", "red", 19, true),
  (7, "Gus", "gold", 60, false)
AS UNUSED_TABLE_NAME(id, name, team, age, active)),
t_3_Proj AS (SELECT * FROM VALUES
  (10, "red", 300),
  (11, "red", 1200),
  (12, "blue", 800),
  (13, "green", 50),
  (14, "blue", 90)
AS UNUSED_TABLE_NAME(pid, team, budget)),
t_4_A AS (SELECT * FROM VALUES
  (1, 10, 8),
  (1, 11, 4),
  (2, 10, 12),
  (3, 12, 20),
  (3, 14, 2),
  (4, 12, 6),
  (6, 11, 15),
  (5, 13, 1)
AS UNUSED_TABLE_NAME(id, pid, hours)),
t_1_Missing AS (SELECT
  synalog_computed.synalog_v0 AS id,
  synalog_computed.synalog_v1 AS pid
FROM
  (WITH synalog_read0 AS (
    SELECT
      t_2_Person.id AS synalog_v0,
      Proj.pid AS synalog_v1
    FROM
      t_0_Person AS t_2_Person, t_3_Proj AS Proj
    WHERE
      (Proj.team = t_2_Person.team)
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0, synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, t_4_A AS A
    WHERE
      (A.id = synalog_outer.synalog_k0) AND
      (A.pid = synalog_outer.synalog_k1)
    GROUP BY synalog_outer.synalog_k0, synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0 AND synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL))
SELECT
  synalog_computed.synalog_v0 AS id
FROM
  (WITH synalog_read0 AS (
    SELECT
      Person.id AS synalog_v0
    FROM
      t_0_Person AS Person
    WHERE
      (Person.team = "gold")
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_1_Missing AS Missing
    WHERE
      (Missing.id = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL);