-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_4_Employees AS (SELECT * FROM VALUES
  (1, "ann", "eng", 10, "active", "https://x/ann"),
  (2, "bob", "eng", 10, "active", "https://x/bob"),
  (3, "cid", "ops", 20, "inactive", "https://x/cid"),
  (4, "dan", "ops", 20, "active", "https://x/dan"),
  (5, "eve", "eng", 30, "active", "https://x/eve")
AS UNUSED_TABLE_NAME(person_id, name, dept, team_id, status, url)),
t_2_Person AS (SELECT
  t_3_Employees.person_id AS person_id,
  t_3_Employees.name AS name,
  t_3_Employees.url AS url
FROM
  t_4_Employees AS t_3_Employees
GROUP BY 1, 2, 3),
t_6_Teams AS (SELECT * FROM VALUES
  (10, "core"),
  (20, "infra"),
  (30, "data")
AS UNUSED_TABLE_NAME(team_id, team)),
t_5_Team AS (SELECT
  Teams.team_id AS team_id,
  Teams.team AS team
FROM
  t_6_Teams AS Teams
GROUP BY 1, 2),
t_0_MemberOf AS (SELECT
  Person.person_id AS person_id,
  t_1_Team.team_id AS team_id
FROM
  t_2_Person AS Person, t_5_Team AS t_1_Team, t_4_Employees AS Employees
WHERE
  (Employees.person_id = Person.person_id) AND
  (Employees.team_id = t_1_Team.team_id)
GROUP BY 1, 2),
t_11_Management AS (SELECT * FROM VALUES
  (1, 2),
  (1, 5),
  (4, 3),
  (2, 6)
AS UNUSED_TABLE_NAME(manager_id, employee_id)),
t_7_Manages AS (SELECT
  t_8_Person.person_id AS manager_id,
  t_9_Person.person_id AS employee_id
FROM
  t_2_Person AS t_8_Person, t_2_Person AS t_9_Person, t_11_Management AS Management
WHERE
  (Management.manager_id = t_8_Person.person_id) AND
  (Management.employee_id = t_9_Person.person_id)
GROUP BY 1, 2)
SELECT
  Manages.manager_id AS manager_id
FROM
  t_0_MemberOf AS MemberOf, t_7_Manages AS Manages
WHERE
  (MemberOf.team_id = 10) AND
  (Manages.employee_id = MemberOf.person_id)
GROUP BY 1 ORDER BY manager_id NULLS LAST;