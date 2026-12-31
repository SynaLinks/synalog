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
  
) AS UNUSED_TABLE_NAME  ),
t_3_C AS (SELECT * FROM (
  
    SELECT
      'ann' AS c
   UNION ALL
  
    SELECT
      'bob' AS c
   UNION ALL
  
    SELECT
      'cid' AS c
   UNION ALL
  
    SELECT
      'dee' AS c
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_C.c AS c,
  (SELECT
  SUM(MagicalEntangle(O.amt, x_6.value)) AS synalog_value
FROM
  t_1_O AS O, JSON_EACH(JSON_ARRAY(0)) as x_6
WHERE
  (O.c = t_0_C.c)) AS t,
  (SELECT
  SUM(MagicalEntangle(1, x_9.value)) AS synalog_value
FROM
  t_1_O AS t_2_O, JSON_EACH(JSON_ARRAY(0)) as x_9
WHERE
  (t_2_O.c = t_0_C.c)) AS n
FROM
  t_3_C AS t_0_C ORDER BY c NULLS LAST;