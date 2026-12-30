-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Person AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS name,
      30 AS age
   UNION ALL
  
    SELECT
      2 AS id,
      'bob' AS name,
      null AS age
   UNION ALL
  
    SELECT
      3 AS id,
      'cid' AS name,
      25 AS age
   UNION ALL
  
    SELECT
      4 AS id,
      null AS name,
      40 AS age
   UNION ALL
  
    SELECT
      5 AS id,
      'eve' AS name,
      null AS age
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Person.id AS id,
  (CASE WHEN TYPEOF((Person.age) + (1)) = 'real' AND TYPEOF(Person.age) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (Person.age) + (1) END) AS next
FROM
  t_0_Person AS Person ORDER BY id NULLS LAST, next NULLS LAST;