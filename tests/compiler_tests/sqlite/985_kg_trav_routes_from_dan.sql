-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH RECURSIVE t_10_Employees AS (SELECT * FROM (
  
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
t_9_Person AS (SELECT
  Employees.person_id AS person_id,
  Employees.name AS name,
  Employees.url AS url
FROM
  t_10_Employees AS Employees
GROUP BY Employees.person_id, Employees.name, Employees.url),
t_12_Management AS (SELECT * FROM (
  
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
t_6_Manages AS (SELECT
  t_7_Person.person_id AS manager_id,
  t_8_Person.person_id AS employee_id
FROM
  t_9_Person AS t_7_Person, t_9_Person AS t_8_Person, t_12_Management AS Management
WHERE
  (Management.manager_id = t_7_Person.person_id) AND
  (Management.employee_id = t_8_Person.person_id)
GROUP BY t_7_Person.person_id, t_8_Person.person_id),
t_1_PathTo_RecursiveCte AS (SELECT * FROM (
  SELECT
    Manages.manager_id AS source,
    Manages.employee_id AS target,
    ((((t_4_Person.name) || (' > '))) || (t_5_Person.name)) AS path,
    0 AS synalog_step
  FROM
    t_6_Manages AS Manages, t_9_Person AS t_4_Person, t_9_Person AS t_5_Person
  WHERE
    (Manages.manager_id = t_4_Person.person_id) AND
    (Manages.employee_id = t_5_Person.person_id)
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_13_PathTo_RecursiveCte.source AS source,
  t_14_Manages.employee_id AS target,
  ((((t_13_PathTo_RecursiveCte.path) || (' > '))) || (t_16_Person.name)) AS path,
  (CASE WHEN TYPEOF((t_13_PathTo_RecursiveCte.synalog_step) + (1)) = 'real' AND TYPEOF(t_13_PathTo_RecursiveCte.synalog_step) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (t_13_PathTo_RecursiveCte.synalog_step) + (1) END) AS synalog_step
FROM
  t_1_PathTo_RecursiveCte AS t_13_PathTo_RecursiveCte, t_6_Manages AS t_14_Manages, t_9_Person AS t_16_Person
WHERE
  (t_13_PathTo_RecursiveCte.synalog_step < 4) AND
  (t_14_Manages.manager_id = t_13_PathTo_RecursiveCte.target) AND
  (t_14_Manages.employee_id = t_16_Person.person_id)),
t_0_PathTo AS (SELECT
  PathTo_RecursiveCte.source AS source,
  PathTo_RecursiveCte.target AS target,
  PathTo_RecursiveCte.path AS path
FROM
  t_1_PathTo_RecursiveCte AS PathTo_RecursiveCte
GROUP BY PathTo_RecursiveCte.source, PathTo_RecursiveCte.target, PathTo_RecursiveCte.path)
SELECT
  Person.name AS target,
  PathTo.path AS path
FROM
  t_0_PathTo AS PathTo, t_9_Person AS Person
WHERE
  (PathTo.source = 4) AND
  (PathTo.target = Person.person_id)
GROUP BY Person.name, PathTo.path ORDER BY target NULLS LAST, path NULLS LAST;