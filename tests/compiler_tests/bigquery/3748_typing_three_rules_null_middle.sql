-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_U AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      1.5 AS v
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(null AS INT64) AS v
   UNION ALL
  
    SELECT
      3 AS k,
      2 AS v
  
) AS UNUSED_TABLE_NAME  )
SELECT
  U.k AS k,
  U.v AS v
FROM
  t_0_U AS U ORDER BY k NULLS LAST;