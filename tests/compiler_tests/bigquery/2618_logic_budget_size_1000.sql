-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Proj AS (SELECT * FROM (
  
    SELECT
      10 AS pid,
      "red" AS team,
      300 AS budget
   UNION ALL
  
    SELECT
      11 AS pid,
      "red" AS team,
      1200 AS budget
   UNION ALL
  
    SELECT
      12 AS pid,
      "blue" AS team,
      800 AS budget
   UNION ALL
  
    SELECT
      13 AS pid,
      "green" AS team,
      50 AS budget
   UNION ALL
  
    SELECT
      14 AS pid,
      "blue" AS team,
      90 AS budget
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Proj.pid AS pid,
  CASE WHEN (Proj.budget > 1000) THEN "big" ELSE "small" END AS size
FROM
  t_0_Proj AS Proj ORDER BY pid NULLS LAST, size NULLS LAST;