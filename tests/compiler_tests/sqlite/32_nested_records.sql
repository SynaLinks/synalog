-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Person AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      JSON_OBJECT('contact', JSON(JSON_OBJECT('email', 'alice@example.com', 'phone', '123')), 'name', 'Alice') AS info
   UNION ALL
  
    SELECT
      2 AS id,
      JSON_OBJECT('contact', JSON(JSON_OBJECT('email', 'bob@example.com', 'phone', '456')), 'name', 'Bob') AS info
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Person.id AS id,
  JSON_EXTRACT(Person.info, "$.name") AS name,
  JSON_EXTRACT(JSON_EXTRACT(Person.info, "$.contact"), "$.email") AS email
FROM
  t_0_Person AS Person ORDER BY id NULLS LAST;