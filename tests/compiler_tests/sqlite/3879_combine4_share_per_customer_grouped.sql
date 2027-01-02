-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_O AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS c,
      30 AS amt
   UNION ALL
  
    SELECT
      2 AS id,
      'ann' AS c,
      12 AS amt
   UNION ALL
  
    SELECT
      3 AS id,
      'bob' AS c,
      50 AS amt
   UNION ALL
  
    SELECT
      4 AS id,
      'cid' AS c,
      7 AS amt
   UNION ALL
  
    SELECT
      5 AS id,
      'cid' AS c,
      7 AS amt
   UNION ALL
  
    SELECT
      6 AS id,
      'cid' AS c,
      40 AS amt
   UNION ALL
  
    SELECT
      7 AS id,
      'bob' AS c,
      5 AS amt
  
) AS UNUSED_TABLE_NAME  )
SELECT
  O.c AS c,
  MAX((CAST(O.amt AS REAL) / NULLIF((SELECT
  SUM(MagicalEntangle(t_0_O.amt, x_7.value)) AS synalog_value
FROM
  t_1_O AS t_0_O, JSON_EACH(JSON_ARRAY(0)) as x_7
WHERE
  (t_0_O.c = O.c)), 0))) AS s
FROM
  t_1_O AS O
GROUP BY O.c ORDER BY c NULLS LAST;