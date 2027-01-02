-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      CAST(null AS INT64) AS x
   UNION ALL
  
    SELECT
      2 AS k,
      4 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.k AS k,
  (((V.x) + (1)) IS NULL) AS n
FROM
  t_0_V AS V ORDER BY k NULLS LAST;