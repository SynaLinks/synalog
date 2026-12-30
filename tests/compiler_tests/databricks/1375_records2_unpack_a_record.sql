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
  Emp.dept AS dept,
  Emp.salary AS salary
FROM
  t_0_Emp AS Emp
WHERE
  (Emp.salary < 4500) AND
  (STRUCT(Emp.city AS city, Emp.dept AS dept, Emp.salary AS salary) = STRUCT(Emp.city AS city, Emp.dept AS dept, Emp.salary AS salary)) ORDER BY name NULLS LAST, dept NULLS LAST, salary NULLS LAST;