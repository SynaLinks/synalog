-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_B AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      CAST(null AS INT64) AS v
   UNION ALL
  
    SELECT
      2 AS k,
      5 AS v
  
) AS UNUSED_TABLE_NAME  )
SELECT
  B.k AS k,
  B.v AS v
FROM
  t_0_B AS B ORDER BY k NULLS LAST;