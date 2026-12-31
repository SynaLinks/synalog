-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_N AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      JSON_OBJECT('a', 'x', 'b', 1) AS r
   UNION ALL
  
    SELECT
      2 AS k,
      JSON_OBJECT('a', null, 'b', 2) AS r
   UNION ALL
  
    SELECT
      3 AS k,
      JSON_OBJECT('a', 'z', 'b', null) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  N.k AS k,
  COALESCE(JSON_EXTRACT(N.r, "$.b"), 0) AS b
FROM
  t_0_N AS N ORDER BY k NULLS LAST;