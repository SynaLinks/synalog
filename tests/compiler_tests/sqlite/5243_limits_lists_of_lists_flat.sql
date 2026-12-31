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
  x_5.value AS x
FROM
  t_1_L AS t_0_L, JSON_EACH(t_0_L.l) as x_4, JSON_EACH(x_4.value) as x_5 ORDER BY i NULLS LAST, x NULLS LAST;