-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_6_Employees AS (SELECT * FROM (
  
    SELECT
      1 AS person_id,
      'ann' AS name,
      'eng' AS dept,
      10 AS team_id,
      'active' AS status,
      'https://x/ann' AS url
   UNION ALL
  
    SELECT
      2 AS person_id,
      'bob' AS name,
      'eng' AS dept,
      10 AS team_id,
      'active' AS status,
      'https://x/bob' AS url
   UNION ALL
  
    SELECT
      3 AS person_id,
      'cid' AS name,
      'ops' AS dept,
      20 AS team_id,
      'inactive' AS status,
      'https://x/cid' AS url
   UNION ALL
  
    SELECT
      4 AS person_id,
      'dan' AS name,
      'ops' AS dept,
      20 AS team_id,
      'active' AS status,
      'https://x/dan' AS url
   UNION ALL
  
    SELECT
      5 AS person_id,
      'eve' AS name,
      'eng' AS dept,
      30 AS team_id,
      'active' AS status,
      'https://x/eve' AS url
  
) AS UNUSED_TABLE_NAME  ),
t_5_Person AS (SELECT
  Employees.person_id AS person_id,
  Employees.name AS name,
  Employees.url AS url
FROM
  t_6_Employees AS Employees
GROUP BY Employees.person_id, Employees.name, Employees.url),
t_8_Management AS (SELECT * FROM (
  
    SELECT
      1 AS manager_id,
      2 AS employee_id
   UNION ALL
  
    SELECT
      1 AS manager_id,
      5 AS employee_id
   UNION ALL
  
    SELECT
      4 AS manager_id,
      3 AS employee_id
   UNION ALL
  
    SELECT
      2 AS manager_id,
      6 AS employee_id
  
) AS UNUSED_TABLE_NAME  ),
t_3_Manages AS (SELECT
  Person.person_id AS manager_id,
  t_4_Person.person_id AS employee_id
FROM
  t_5_Person AS Person, t_5_Person AS t_4_Person, t_8_Management AS Management
WHERE
  (Management.manager_id = Person.person_id) AND
  (Management.employee_id = t_4_Person.person_id)
GROUP BY Person.person_id, t_4_Person.person_id),
t_2_Below_RecursiveCte AS (SELECT * FROM (
  SELECT
    Manages.manager_id AS manager_id,
    Manages.employee_id AS employee_id,
    0 AS synalog_step
  FROM
    t_3_Manages AS Manages
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_9_Below_RecursiveCte.manager_id AS manager_id,
  t_10_Manages.employee_id AS employee_id,
  (CASE WHEN TYPEOF((t_9_Below_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_9_Below_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_9_Below_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_2_Below_RecursiveCte AS t_9_Below_RecursiveCte, t_3_Manages AS t_10_Manages
WHERE
  (t_9_Below_RecursiveCte.synalog_step < 6) AND
  (t_10_Manages.manager_id = t_9_Below_RecursiveCte.employee_id)),
t_1_Below AS (SELECT
  Below_RecursiveCte.manager_id AS manager_id,
  Below_RecursiveCte.employee_id AS employee_id
FROM
  t_2_Below_RecursiveCte AS Below_RecursiveCte
GROUP BY Below_RecursiveCte.manager_id, Below_RecursiveCte.employee_id),
t_0_Count AS (SELECT
  SUM(1) AS n
FROM
  t_1_Below AS Below
WHERE
  (Below.manager_id = 5))
SELECT
  COALESCE(Count.n, 0) AS n
FROM
  t_0_Count AS Count;