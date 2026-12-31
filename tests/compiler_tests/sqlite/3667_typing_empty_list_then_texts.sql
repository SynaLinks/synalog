-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      JSON_ARRAY() AS l
   UNION ALL
  
    SELECT
      2 AS k,
      JSON_ARRAY('a', 'b') AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.k AS k,
  JSON_ARRAY_LENGTH(V.l) AS n
FROM
  t_0_V AS V ORDER BY k NULLS LAST;