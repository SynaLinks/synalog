-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      JSON_ARRAY(JSON_ARRAY(1, 2), JSON_ARRAY(3)) AS l
   UNION ALL
  
    SELECT
      2 AS i,
      JSON_ARRAY(JSON_ARRAY(3), JSON_ARRAY(1)) AS l
   UNION ALL
  
    SELECT
      3 AS i,
      JSON_ARRAY(JSON_ARRAY(7)) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.i AS i,
  4 AS j
FROM
  t_1_L AS t_0_L
WHERE
  (t_0_L.l COLLATE SYNALOG_JSON = JSON_ARRAY(JSON_ARRAY(1, 2), JSON_ARRAY(3)));