-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_B AS (SELECT * FROM (
  
    SELECT
      '1' AS k
   UNION ALL
  
    SELECT
      '01' AS k
  
) AS UNUSED_TABLE_NAME  )
SELECT
  'x' AS t
FROM
  t_0_B AS B
WHERE
  (B.k = '1')
GROUP BY ('x' || '');