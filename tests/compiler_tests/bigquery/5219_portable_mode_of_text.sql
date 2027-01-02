-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

CREATE TEMP FUNCTION IF NOT EXISTS synalog_mode(l ANY TYPE) AS ((SELECT x FROM UNNEST(l) AS x GROUP BY x ORDER BY COUNT(*) DESC, x = x DESC, x LIMIT 1));
WITH t_1_W AS (SELECT * FROM (
  
    SELECT
      "a" AS g,
      "pear" AS w
   UNION ALL
  
    SELECT
      "a" AS g,
      "fig" AS w
   UNION ALL
  
    SELECT
      "a" AS g,
      "pear" AS w
   UNION ALL
  
    SELECT
      "a" AS g,
      "fig" AS w
   UNION ALL
  
    SELECT
      "a" AS g,
      "kiwi" AS w
   UNION ALL
  
    SELECT
      "a" AS g,
      CAST(null AS STRING) AS w
   UNION ALL
  
    SELECT
      "b" AS g,
      "kiwi" AS w
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_W.g AS g,
  synalog_mode(ARRAY_AGG(t_0_W.w IGNORE NULLS)) AS m
FROM
  t_1_W AS t_0_W
GROUP BY g;