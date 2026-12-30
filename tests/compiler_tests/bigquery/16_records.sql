-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Person AS (SELECT * FROM (
  
    SELECT
      STRUCT(30 AS age, "Alice" AS name) AS info
   UNION ALL
  
    SELECT
      STRUCT(25 AS age, "Bob" AS name) AS info
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Person.info.name AS name
FROM
  t_0_Person AS Person ORDER BY name NULLS LAST;