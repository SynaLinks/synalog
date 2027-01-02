-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      STRUCT(2 AS k) AS r
   UNION ALL
  
    SELECT
      STRUCT(1 AS k) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_R.r.k AS k
FROM
  t_1_R AS t_0_R ORDER BY k NULLS LAST;