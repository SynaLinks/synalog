-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Emp AS (SELECT * FROM VALUES
  ("ann", "eng", 7000, "paris"),
  ("bob", "eng", 5200, "lyon"),
  ("cid", "ops", 4100, "paris"),
  ("dan", "ops", 3900, "nice"),
  ("eve", "sales", 6100, "lyon"),
  ("fay", "sales", 2800, "paris"),
  ("gus", "hr", 4500, "nice"),
  ("hal", "eng", 9100, "nice")
AS UNUSED_TABLE_NAME(name, dept, salary, city))
SELECT
  Emp.name AS name,
  ((STRUCT(Emp.salary AS base, ((Emp.salary) - (1000)) AS bonus).base) + (STRUCT(Emp.salary AS base, ((Emp.salary) - (1000)) AS bonus).bonus)) AS total
FROM
  t_0_Emp AS Emp ORDER BY name NULLS LAST, total NULLS LAST;