-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_N AS (SELECT * FROM (
  
    SELECT
      -7 AS x
   UNION ALL
  
    SELECT
      -2 AS x
   UNION ALL
  
    SELECT
      0 AS x
   UNION ALL
  
    SELECT
      3 AS x
   UNION ALL
  
    SELECT
      12 AS x
   UNION ALL
  
    SELECT
      1099511627776 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_N.x AS x,
  (CASE WHEN TYPEOF(- (t_0_N.x)) = 'real' AND TYPEOF(t_0_N.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE - (t_0_N.x) END) AS n
FROM
  t_1_N AS t_0_N ORDER BY x NULLS LAST, n NULLS LAST;