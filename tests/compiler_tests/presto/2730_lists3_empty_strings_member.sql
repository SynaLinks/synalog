-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_S AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      ARRAY['a', 'b'] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      CAST(ARRAY[] AS array(varchar)) AS l
   UNION ALL
  
    SELECT
      3 AS k,
      CAST(null AS array(varchar)) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  S.k AS k
FROM
  t_0_S AS S, UNNEST(TRANSFORM(S.l, synalog_e -> ROW(synalog_e))) as pushkin(x_3)
WHERE
  ('a' = x_3);