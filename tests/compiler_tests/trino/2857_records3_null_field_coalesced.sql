-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_N AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      CAST(CAST(ROW('x', 1) AS ROW(a varchar, b bigint)) AS ROW(a varchar, b double)) AS r
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(CAST(ROW(null, 2) AS ROW(a varchar, b bigint)) AS ROW(a varchar, b double)) AS r
   UNION ALL
  
    SELECT
      3 AS k,
      CAST(ROW('z', null) AS ROW(a varchar, b double)) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  N.k AS k,
  COALESCE(N.r.b, 0) AS b
FROM
  t_0_N AS N ORDER BY k;