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
  SUM((CASE WHEN TYPEOF(((SELECT
  MAX(MagicalEntangle(t_0_O.amt, x_6.value)) AS synalog_value
FROM
  t_1_O AS t_0_O, JSON_EACH(JSON_ARRAY(0)) as x_6
WHERE
  (t_0_O.c = 'cid'))) - (O.amt)) = 'real' AND TYPEOF((SELECT
  MAX(MagicalEntangle(t_0_O.amt, x_6.value)) AS synalog_value
FROM
  t_1_O AS t_0_O, JSON_EACH(JSON_ARRAY(0)) as x_6
WHERE
  (t_0_O.c = 'cid'))) = 'integer' AND TYPEOF(O.amt) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((SELECT
  MAX(MagicalEntangle(t_0_O.amt, x_6.value)) AS synalog_value
FROM
  t_1_O AS t_0_O, JSON_EACH(JSON_ARRAY(0)) as x_6
WHERE
  (t_0_O.c = 'cid'))) - (O.amt) END)) AS s
FROM
  t_1_O AS O
WHERE
  (O.c = 'cid');