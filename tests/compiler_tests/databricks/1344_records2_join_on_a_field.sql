-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Emp AS (SELECT * FROM VALUES
  ("ann", "eng", 7000, "paris"),
  ("bob", "eng", 5200, "lyon"),
  ("cid", "ops", 4100, "paris"),
  ("dan", "ops", 3900, "nice"),
  ("eve", "sales", 6100, "lyon"),
  ("fay", "sales", 2800, "paris"),
  ("gus", "hr", 4500, "nice"),
  ("hal", "eng", 9100, "nice")
AS UNUSED_TABLE_NAME(name, dept, salary, city)),
t_2_Floor AS (SELECT * FROM VALUES
  ("eng", 3),
  ("ops", 1),
  ("sales", 2),
  ("hr", 1)
AS UNUSED_TABLE_NAME(dept, floor))
SELECT
  Emp.name AS name,
  t_0_Floor.floor AS floor
FROM
  t_1_Emp AS Emp, t_2_Floor AS t_0_Floor
WHERE
  (t_0_Floor.dept = Emp.dept) ORDER BY name NULLS LAST, floor NULLS LAST;