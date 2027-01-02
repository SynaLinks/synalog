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
t_7_A AS (SELECT * FROM VALUES
  (1, 10, 8),
  (1, 11, 4),
  (2, 10, 12),
  (3, 12, 20),
  (3, 14, 2),
  (4, 12, 6),
  (6, 11, 15),
  (5, 13, 1)
AS UNUSED_TABLE_NAME(id, pid, hours)),
t_6_Hours AS (SELECT
  A.id AS id,
  SUM(A.hours) AS h
FROM
  t_7_A AS A
GROUP BY 1),
t_2_Tag AS (SELECT * FROM (
  
    SELECT
      t_3_Person.id AS id,
      "young" AS tag
    FROM
      t_0_Person AS t_3_Person
    WHERE
      (t_3_Person.age < 30)
   UNION ALL
  
    SELECT
      t_4_Person.id AS id,
      "active" AS tag
    FROM
      t_0_Person AS t_4_Person
    WHERE
      t_4_Person.active
   UNION ALL
  
    SELECT
      t_5_Hours.id AS id,
      "busy" AS tag
    FROM
      t_6_Hours AS t_5_Hours
    WHERE
      (t_5_Hours.h > 10)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  synalog_computed.synalog_v0 AS id
FROM
  (WITH synalog_read0 AS (
    SELECT
      Person.id AS synalog_v0
    FROM
      t_0_Person AS Person
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k0 AS synalog_k0
    FROM
      (SELECT DISTINCT synalog_v0 AS synalog_k0 FROM synalog_read0) AS synalog_outer, t_2_Tag AS t_1_Tag
    WHERE
      (t_1_Tag.id = synalog_outer.synalog_k0)
    GROUP BY synalog_outer.synalog_k0
  ) AS synalog_s0 ON synalog_s0.synalog_k0 IS NOT DISTINCT FROM synalog_read0.synalog_v0) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL) ORDER BY id NULLS LAST;