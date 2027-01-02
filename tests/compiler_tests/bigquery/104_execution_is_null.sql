-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_R AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      CAST(null AS INT64) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  R.x AS x
FROM
  t_0_R AS R
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    (SELECT 'singleton' as s) as unused_singleton
  WHERE
    (R.x IS NULL)) IS NULL);