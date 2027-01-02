-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

CREATE TEMP FUNCTION IF NOT EXISTS synalog_set(l ANY TYPE) AS (IF(l IS NULL, NULL, ARRAY(SELECT x FROM UNNEST(l) AS x GROUP BY x ORDER BY x = x DESC, x)));
WITH t_2_V AS (SELECT * FROM (
  
    SELECT
      "a" AS g,
      1 AS x
   UNION ALL
  
    SELECT
      "a" AS g,
      2 AS x
   UNION ALL
  
    SELECT
      "b" AS g,
      2 AS x
   UNION ALL
  
    SELECT
      "c" AS g,
      3 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_1_S AS (SELECT
  V.g AS g,
  synalog_set(ARRAY_AGG(V.x)) AS s
FROM
  t_2_V AS V
GROUP BY g)
SELECT
  t_0_S.g AS g
FROM
  t_1_S AS t_0_S, UNNEST(t_0_S.s) as x_3
WHERE
  (2 = x_3) ORDER BY g NULLS LAST;