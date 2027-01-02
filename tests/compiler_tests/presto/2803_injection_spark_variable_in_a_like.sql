-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      '${a}b' AS s
   UNION ALL
  
    SELECT
      2 AS id,
      'b' AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.id AS id
FROM
  t_0_V AS V
WHERE
  (V.s LIKE '${a}%' ESCAPE '\');