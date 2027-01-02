-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      CAST(null AS INT64) AS x
   UNION ALL
  
    SELECT
      2 AS k,
      2 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_V.k AS k,
  COALESCE(((t_0_V.x) * (t_0_V.x)), -1) AS v
FROM
  t_1_V AS t_0_V ORDER BY k NULLS LAST;