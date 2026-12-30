-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_5_Employees AS (SELECT * FROM (
  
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
t_4_Person AS (SELECT
  Employees.person_id AS person_id,
  Employees.name AS name,
  Employees.url AS url
FROM
  t_5_Employees AS Employees
GROUP BY Employees.person_id, Employees.name, Employees.url),
t_7_Management AS (SELECT * FROM (
  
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
t_2_Manages AS (SELECT
  Person.person_id AS manager_id,
  t_3_Person.person_id AS employee_id
FROM
  t_4_Person AS Person, t_4_Person AS t_3_Person, t_7_Management AS Management
WHERE
  (Management.manager_id = Person.person_id) AND
  (Management.employee_id = t_3_Person.person_id)
GROUP BY Person.person_id, t_3_Person.person_id),
t_1_Chain_RecursiveCte AS (SELECT * FROM (
  SELECT
    Manages.employee_id AS employee_id,
    Manages.manager_id AS manager_id,
    0 AS synalog_step
  FROM
    t_2_Manages AS Manages
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_8_Chain_RecursiveCte.employee_id AS employee_id,
  t_9_Manages.manager_id AS manager_id,
  (CASE WHEN TYPEOF((t_8_Chain_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_8_Chain_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_8_Chain_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_Chain_RecursiveCte AS t_8_Chain_RecursiveCte, t_2_Manages AS t_9_Manages
WHERE
  (t_8_Chain_RecursiveCte.synalog_step < 6) AND
  (t_9_Manages.employee_id = t_8_Chain_RecursiveCte.manager_id)),
t_0_Chain AS (SELECT
  Chain_RecursiveCte.employee_id AS employee_id,
  Chain_RecursiveCte.manager_id AS manager_id
FROM
  t_1_Chain_RecursiveCte AS Chain_RecursiveCte
GROUP BY Chain_RecursiveCte.employee_id, Chain_RecursiveCte.manager_id)
SELECT
  Chain.manager_id AS manager_id
FROM
  t_0_Chain AS Chain
WHERE
  (Chain.employee_id = 5)
GROUP BY Chain.manager_id ORDER BY manager_id NULLS LAST;