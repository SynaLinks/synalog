-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Person AS (SELECT * FROM (
  
    SELECT
      JSON_OBJECT('age', 30, 'name', 'Alice') AS info
   UNION ALL
  
    SELECT
      JSON_OBJECT('age', 25, 'name', 'Bob') AS info
  
) AS UNUSED_TABLE_NAME  )
SELECT
  JSON_EXTRACT(Person.info, "$.name") AS name
FROM
  t_0_Person AS Person ORDER BY name NULLS LAST;