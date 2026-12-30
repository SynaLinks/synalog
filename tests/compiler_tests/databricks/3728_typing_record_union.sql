-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      STRUCT(2.0E0 AS m, ARRAY(1, 2) AS xs) AS r
   UNION ALL
  
    SELECT
      2 AS id,
      STRUCT(null AS m, ARRAY() AS xs) AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_R.id AS id,
  ARRAY_SIZE(t_0_R.r.xs) AS n,
  t_0_R.r.m AS m
FROM
  t_1_R AS t_0_R ORDER BY id NULLS LAST;