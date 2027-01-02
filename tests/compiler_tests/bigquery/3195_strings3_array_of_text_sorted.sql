-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_4_V AS (SELECT * FROM (
  
    SELECT
      "b" AS w
   UNION ALL
  
    SELECT
      "a" AS w
   UNION ALL
  
    SELECT
      "B" AS w
  
) AS UNUSED_TABLE_NAME  ),
t_1_L AS (SELECT
  ARRAY_AGG(V.w order by V.w = V.w desc, [V.w][offset(0)]) AS l
FROM
  t_4_V AS V)
SELECT
  ARRAY_TO_STRING(t_0_L.l, ",") AS s
FROM
  t_1_L AS t_0_L;