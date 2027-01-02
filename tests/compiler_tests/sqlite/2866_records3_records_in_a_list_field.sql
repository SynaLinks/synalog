-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      JSON_OBJECT('items', JSON(JSON_ARRAY(JSON(JSON_OBJECT('n', 'p')), JSON(JSON_OBJECT('n', 'q')))), 'name', 'a') AS r
   UNION ALL
  
    SELECT
      JSON_OBJECT('items', JSON(JSON_ARRAY(JSON(JSON_OBJECT('n', 'r')))), 'name', 'b') AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  JSON_EXTRACT(T.r, "$.name") AS name,
  JSON_EXTRACT(x_1.value, "$.n") AS item
FROM
  t_0_T AS T, JSON_EACH(JSON_EXTRACT(T.r, "$.items")) as x_1 ORDER BY name NULLS LAST, item NULLS LAST;