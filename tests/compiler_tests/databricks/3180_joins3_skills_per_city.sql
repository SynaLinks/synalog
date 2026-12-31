-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_S AS (SELECT * FROM VALUES
  (1, "sql"),
  (1, "go"),
  (2, "sql"),
  (3, "rust"),
  (5, "sql"),
  (5, "go"),
  (6, "excel")
AS UNUSED_TABLE_NAME(id, skill)),
t_1_E AS (SELECT * FROM VALUES
  (1, "ann", 10, null),
  (2, "bob", 10, 1),
  (3, "cid", 20, 1),
  (4, "dee", null, 2),
  (5, "eve", 30, 3),
  (6, "fay", 20, null)
AS UNUSED_TABLE_NAME(id, name, dept, boss)),
t_2_D AS (SELECT * FROM VALUES
  (10, "eng", "paris"),
  (20, "ops", "lyon"),
  (40, "hr", "nice"),
  (null, "temp", "lyon")
AS UNUSED_TABLE_NAME(dept, dname, city))
SELECT
  D.city AS city,
  COUNT(DISTINCT S.skill) AS n
FROM
  t_0_S AS S, t_1_E AS E, t_2_D AS D
WHERE
  (E.id = S.id) AND
  (D.dept = E.dept)
GROUP BY 1 ORDER BY city NULLS LAST, n NULLS LAST;