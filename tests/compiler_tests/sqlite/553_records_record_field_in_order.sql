-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      JSON_OBJECT('k', 2) AS r
   UNION ALL
  
    SELECT
      JSON_OBJECT('k', 1) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  JSON_EXTRACT(V.r, "$.k") AS k
FROM
  t_0_V AS V ORDER BY k NULLS LAST;