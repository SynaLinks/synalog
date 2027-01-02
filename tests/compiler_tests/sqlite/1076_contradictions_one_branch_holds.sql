-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT * FROM (
  
    SELECT
      3 AS x
    FROM
      JSON_EACH(JSON_ARRAY(1, 3, 7)) as x_3
    WHERE
      (3 < 0) AND
      (x_3.value = 3)
   UNION ALL
  
    SELECT
      3 AS x
    FROM
      JSON_EACH(JSON_ARRAY(1, 3, 7)) as x_3
    WHERE
      (3 > 1) AND
      (x_3.value = 3)
  
) AS UNUSED_TABLE_NAME  ;