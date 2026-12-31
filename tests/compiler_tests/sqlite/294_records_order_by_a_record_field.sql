-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      JSON_OBJECT('k', 2) AS r
   UNION ALL
  
    SELECT
      JSON_OBJECT('k', 1) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  JSON_EXTRACT(t_0_R.r, "$.k") AS k
FROM
  t_1_R AS t_0_R ORDER BY k NULLS LAST;