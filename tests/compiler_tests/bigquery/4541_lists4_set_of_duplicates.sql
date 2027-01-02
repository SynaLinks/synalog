-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

CREATE TEMP FUNCTION IF NOT EXISTS synalog_set(l ANY TYPE) AS (IF(l IS NULL, NULL, ARRAY(SELECT x FROM UNNEST(l) AS x GROUP BY x ORDER BY x = x DESC, x)));
WITH t_1_V AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      2 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_0_C AS (SELECT
  synalog_set(ARRAY_AGG(V.x)) AS l
FROM
  t_1_V AS V)
SELECT
  ARRAY_LENGTH(C.l) AS n
FROM
  t_0_C AS C;