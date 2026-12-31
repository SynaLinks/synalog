-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ab' AS s
   UNION ALL
  
    SELECT
      2 AS id,
      'ba' AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.id AS id
FROM
  t_0_V AS V
WHERE
  (CASE WHEN V.s IS NULL OR 'b$' IS NULL THEN NULL ELSE V.s REGEXP 'b$' END);