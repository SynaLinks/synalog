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
AS UNUSED_TABLE_NAME(id, name, team, age, active))
SELECT
  synalog_computed.synalog_v0 AS id
FROM
  (WITH synalog_read0 AS (
    SELECT
      Person.id AS synalog_v0,
      Person.team AS synalog_v1
    FROM
      t_0_Person AS Person
  )
  SELECT synalog_read0.synalog_v0 AS synalog_v0, synalog_read0.synalog_v1 AS synalog_v1, synalog_s0.synalog_value AS synalog_c0
  FROM synalog_read0
  LEFT JOIN (
    SELECT
      MIN(1) AS synalog_value,
      synalog_outer.synalog_k1 AS synalog_k1
    FROM
      (SELECT DISTINCT synalog_v1 AS synalog_k1 FROM synalog_read0) AS synalog_outer, LATERAL (SELECT explode(ARRAY("gold", "green")) AS x_5) AS pushkin
    WHERE
      (synalog_outer.synalog_k1 = x_5)
    GROUP BY synalog_outer.synalog_k1
  ) AS synalog_s0 ON synalog_s0.synalog_k1 IS NOT DISTINCT FROM synalog_read0.synalog_v1) AS synalog_computed
WHERE
  (synalog_computed.synalog_c0 IS NULL) ORDER BY id NULLS LAST;