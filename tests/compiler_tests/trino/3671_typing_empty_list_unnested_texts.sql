-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      CAST(ARRAY[] AS array(varchar)) AS l
   UNION ALL
  
    SELECT
      ARRAY['a', 'b'] AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  SUM(1) AS n
FROM
  t_0_V AS V, UNNEST(TRANSFORM(V.l, synalog_e -> ROW(synalog_e))) as pushkin(x_1);