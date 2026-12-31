-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      ARRAY[ARRAY[1, 2], ARRAY[3]] AS l
   UNION ALL
  
    SELECT
      2 AS i,
      ARRAY[ARRAY[3], ARRAY[1]] AS l
   UNION ALL
  
    SELECT
      3 AS i,
      ARRAY[ARRAY[7]] AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.i AS i,
  4 AS j
FROM
  t_1_L AS t_0_L
WHERE
  (IF(t_0_L.l IS NULL, NULL, ROW(t_0_L.l IS NULL, TRANSFORM(COALESCE(t_0_L.l, ARRAY[]), synalog_l0 -> ROW(synalog_l0 IS NULL, TRANSFORM(COALESCE(synalog_l0, ARRAY[]), synalog_l1 -> ROW(synalog_l1 IS NULL, COALESCE(synalog_l1 <> synalog_l1, false), CASE WHEN synalog_l1 = synalog_l1 THEN synalog_l1 ELSE 0 END)))))) = IF(ARRAY[ARRAY[1, 2], ARRAY[3]] IS NULL, NULL, ROW(ARRAY[ARRAY[1, 2], ARRAY[3]] IS NULL, TRANSFORM(COALESCE(ARRAY[ARRAY[1, 2], ARRAY[3]], ARRAY[]), synalog_l0 -> ROW(synalog_l0 IS NULL, TRANSFORM(COALESCE(synalog_l0, ARRAY[]), synalog_l1 -> ROW(synalog_l1 IS NULL, COALESCE(synalog_l1 <> synalog_l1, false), CASE WHEN synalog_l1 = synalog_l1 THEN synalog_l1 ELSE 0 END)))))));