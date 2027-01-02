-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      9 AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  x_4.value AS x
FROM
  JSON_EACH(JSON_ARRAY(1, 2, 3)) as x_4
WHERE
  ((SELECT
    MIN(MagicalEntangle(1, x_8.value)) AS synalog_value
  FROM
    t_0_E AS E, JSON_EACH(JSON_ARRAY(0)) as x_8
  WHERE
    (E.b > 5) AND
    (E.a = x_4.value)) IS NULL) ORDER BY x NULLS LAST;