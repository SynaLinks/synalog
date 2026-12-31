-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Follows AS (SELECT * FROM (
  
    SELECT
      'ann' AS a,
      'bob' AS b
   UNION ALL
  
    SELECT
      'bob' AS a,
      'ann' AS b
   UNION ALL
  
    SELECT
      'ann' AS a,
      'cat' AS b
   UNION ALL
  
    SELECT
      'cat' AS a,
      'dan' AS b
   UNION ALL
  
    SELECT
      'dan' AS a,
      'cat' AS b
   UNION ALL
  
    SELECT
      'bob' AS a,
      'cat' AS b
   UNION ALL
  
    SELECT
      'eve' AS a,
      'ann' AS b
   UNION ALL
  
    SELECT
      'eve' AS a,
      'bob' AS b
   UNION ALL
  
    SELECT
      'eve' AS a,
      'cat' AS b
   UNION ALL
  
    SELECT
      'dan' AS a,
      'eve' AS b
   UNION ALL
  
    SELECT
      'fay' AS a,
      'cat' AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Follows.a AS a,
  Follows.b AS b
FROM
  t_0_Follows AS Follows
WHERE
  ((SELECT
    MIN(MagicalEntangle(1, x_7.value)) AS synalog_value
  FROM
    t_0_Follows AS t_1_Follows, JSON_EACH(JSON_ARRAY(0)) as x_7
  WHERE
    (t_1_Follows.a = Follows.b) AND
    (t_1_Follows.b = Follows.a)) IS NULL) ORDER BY a NULLS LAST, b NULLS LAST;