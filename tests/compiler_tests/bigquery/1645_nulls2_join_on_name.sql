-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Person AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      "ann" AS name,
      30 AS age
   UNION ALL
  
    SELECT
      2 AS id,
      "bob" AS name,
      CAST(null AS INT64) AS age
   UNION ALL
  
    SELECT
      3 AS id,
      "cid" AS name,
      25 AS age
   UNION ALL
  
    SELECT
      4 AS id,
      CAST(null AS STRING) AS name,
      40 AS age
   UNION ALL
  
    SELECT
      5 AS id,
      "eve" AS name,
      CAST(null AS INT64) AS age
  
) AS UNUSED_TABLE_NAME  ),
t_2_Role AS (SELECT * FROM (
  
    SELECT
      "ann" AS name,
      "admin" AS role
   UNION ALL
  
    SELECT
      "cid" AS name,
      "user" AS role
   UNION ALL
  
    SELECT
      CAST(null AS STRING) AS name,
      "ghost" AS role
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Person.id AS id,
  t_0_Role.role AS role
FROM
  t_1_Person AS Person, t_2_Role AS t_0_Role
WHERE
  (t_0_Role.name = Person.name) ORDER BY id NULLS LAST, role NULLS LAST;