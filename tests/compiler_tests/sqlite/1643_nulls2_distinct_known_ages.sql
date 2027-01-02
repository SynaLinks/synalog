-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_Person AS (SELECT * FROM (
  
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
  
) AS UNUSED_TABLE_NAME  ),
t_1_Age AS (SELECT
  Person.age AS age
FROM
  t_2_Person AS Person
WHERE
  ((SELECT
    MIN(MagicalEntangle(1, x_4.value)) AS synalog_value
  FROM
    JSON_EACH(JSON_ARRAY(0)) as x_4
  WHERE
    (Person.age IS NULL)) IS NULL)
GROUP BY Person.age)
SELECT
  SUM(1) AS n
FROM
  t_1_Age AS t_0_Age;