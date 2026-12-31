-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      'a' AS s,
      1 AS n
   UNION ALL
  
    SELECT
      'b' AS s,
      2 AS n
  
) AS UNUSED_TABLE_NAME  )
SELECT
  ((((V.s) || ('-'))) || (SYNALOG_NUMBER_TEXT(V.n))) AS t
FROM
  t_0_V AS V ORDER BY t NULLS LAST;