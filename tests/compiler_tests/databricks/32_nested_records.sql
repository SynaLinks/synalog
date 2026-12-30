-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Person AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      STRUCT(STRUCT("alice@example.com" AS email, "123" AS phone) AS contact, "Alice" AS name) AS info
   UNION ALL
  
    SELECT
      2 AS id,
      STRUCT(STRUCT("bob@example.com" AS email, "456" AS phone) AS contact, "Bob" AS name) AS info
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Person.id AS id,
  Person.info.name AS name,
  Person.info.contact.email AS email
FROM
  t_0_Person AS Person ORDER BY id NULLS LAST;