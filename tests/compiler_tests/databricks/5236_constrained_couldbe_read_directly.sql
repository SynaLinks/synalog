-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_Region AS (SELECT * FROM VALUES
  ("north"),
  ("center"),
  ("south")
AS UNUSED_TABLE_NAME(name)),
t_3_Color AS (SELECT * FROM VALUES
  ("red"),
  ("green")
AS UNUSED_TABLE_NAME(name))
SELECT
  t_0_Region.name AS region,
  t_1_Color.name AS color
FROM
  t_2_Region AS t_0_Region, t_3_Color AS t_1_Color ORDER BY region NULLS LAST, color NULLS LAST;