-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_F AS (SELECT * FROM (
  
    SELECT
      "a" AS g,
      1 AS w
   UNION ALL
  
    SELECT
      "b" AS g,
      2 AS w
   UNION ALL
  
    SELECT
      CAST(null AS STRING) AS g,
      3 AS w
  
) AS UNUSED_TABLE_NAME  ),
t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      "a" AS g,
      10 AS v
   UNION ALL
  
    SELECT
      2 AS id,
      "a" AS g,
      20 AS v
   UNION ALL
  
    SELECT
      3 AS id,
      "b" AS g,
      CAST(null AS INT64) AS v
   UNION ALL
  
    SELECT
      4 AS id,
      CAST(null AS STRING) AS g,
      5 AS v
  
) AS UNUSED_TABLE_NAME  ),
t_1_Used AS (SELECT
  E.g AS g
FROM
  t_2_E AS E
WHERE
  (E.g IS NOT null)
GROUP BY g)
SELECT
  F.w AS w
FROM
  t_0_F AS F
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    t_1_Used AS Used
  WHERE
    (Used.g = F.g)) IS NULL);