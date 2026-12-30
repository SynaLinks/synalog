-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_P AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      STRUCT("a" AS name, 1.5E0 AS score, ARRAY("x") AS tags) AS r
   UNION ALL
  
    SELECT
      2 AS id,
      STRUCT("b" AS name, null AS score, ARRAY() AS tags) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P.id AS id,
  P.r.name AS name,
  ARRAY_SIZE(P.r.tags) AS n,
  P.r.score AS s
FROM
  t_0_P AS P ORDER BY id NULLS LAST;