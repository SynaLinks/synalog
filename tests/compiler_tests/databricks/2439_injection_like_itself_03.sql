-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      "') UNION SELECT 1 --" AS s
   UNION ALL
  
    SELECT
      2 AS id,
      "plain" AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.id AS id
FROM
  t_0_V AS V
WHERE
  (CAST(V.s AS STRING) LIKE "') UNION SELECT 1 --" ESCAPE '\\');