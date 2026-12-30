-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      STRUCT(ARRAY[STRUCT("p" AS n), STRUCT("q" AS n)] AS items, "a" AS name) AS r
   UNION ALL
  
    SELECT
      STRUCT(ARRAY[STRUCT("r" AS n)] AS items, "b" AS name) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  T.r.name AS name,
  x_1.n AS item
FROM
  t_0_T AS T, UNNEST(T.r.items) as x_1 ORDER BY name NULLS LAST, item NULLS LAST;