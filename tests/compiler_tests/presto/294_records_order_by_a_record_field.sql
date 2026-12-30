-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      CAST(ROW(2) AS ROW(k bigint)) AS r
   UNION ALL
  
    SELECT
      CAST(ROW(1) AS ROW(k bigint)) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_R.r.k AS k
FROM
  t_1_R AS t_0_R ORDER BY k;