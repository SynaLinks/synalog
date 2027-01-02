-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_WithNull AS (SELECT * FROM (
  
    SELECT
      CAST(null AS INT64) AS x
   UNION ALL
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  SUM(1) AS n
FROM
  t_0_WithNull AS WithNull
WHERE
  (WithNull.x IS null);