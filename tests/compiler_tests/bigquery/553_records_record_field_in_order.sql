-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      STRUCT(2 AS k) AS r
   UNION ALL
  
    SELECT
      STRUCT(1 AS k) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.r.k AS k
FROM
  t_0_V AS V ORDER BY k NULLS LAST;