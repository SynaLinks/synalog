-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_F AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      0.0 AS x
   UNION ALL
  
    SELECT
      2 AS i,
      -0.0 AS x
   UNION ALL
  
    SELECT
      3 AS i,
      (CAST(0.0 AS REAL) * (-1)) AS x
  
) AS UNUSED_TABLE_NAME  ),
t_1_Group AS (SELECT
  F.x AS x,
  SUM(1) AS n
FROM
  t_2_F AS F
GROUP BY F.x)
SELECT
  t_0_Group.n AS n
FROM
  t_1_Group AS t_0_Group;