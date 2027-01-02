-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_A AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      'paris' AS c
   UNION ALL
  
    SELECT
      2 AS k,
      'lyon' AS c
  
) AS UNUSED_TABLE_NAME  )
SELECT
  A.k AS k,
  A.c AS c
FROM
  t_0_A AS A, UNNEST(TRANSFORM(ARRAY[1, 2], synalog_e -> ROW(synalog_e))) as pushkin(x_6)
WHERE
  (A.k = x_6) ORDER BY k;