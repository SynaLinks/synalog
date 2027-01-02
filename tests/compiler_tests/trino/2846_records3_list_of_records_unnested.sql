-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      ARRAY[CAST(ROW('a', 1) AS ROW(n varchar, v bigint)), CAST(ROW('b', 2) AS ROW(n varchar, v bigint))] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      ARRAY[CAST(ROW('c', 3) AS ROW(n varchar, v bigint))] AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  T.k AS k,
  IF(x_3 IS NULL, NULL, x_3.n) AS n,
  IF(x_3 IS NULL, NULL, x_3.v) AS v
FROM
  t_0_T AS T, UNNEST(TRANSFORM(T.l, synalog_e -> ROW(synalog_e))) as pushkin(x_3) ORDER BY k, n;