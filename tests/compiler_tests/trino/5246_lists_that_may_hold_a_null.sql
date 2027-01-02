-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.synalog_home.P;
CREATE TABLE synalog_home.synalog_home.P AS WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      5 AS x
   UNION ALL
  
    SELECT
      2 AS i,
      null AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  ARRAY_AGG(T.x) AS "some",
  ARRAY_AGG(T.i) AS "all"
FROM
  t_0_T AS T;

-- Interacting with table synalog_home.synalog_home.P

SELECT * FROM (
SELECT
  CAST(ROW(P."all", P."some") AS ROW("all" array(bigint), "some" array(bigint))) AS r,
  ARRAY[1, 2] AS known
FROM
  synalog_home.synalog_home.P AS P
) AS UNUSED_TABLE_NAME ORDER BY r IS NULL ASC, ROW(r IS NULL, ROW(IF(r IS NULL, NULL, r."all") IS NULL, TRANSFORM(COALESCE(IF(r IS NULL, NULL, r."all"), ARRAY[]), synalog_l0 -> ROW(synalog_l0 IS NULL, COALESCE(synalog_l0 <> synalog_l0, false), CASE WHEN synalog_l0 = synalog_l0 THEN synalog_l0 ELSE 0 END))), ROW(IF(r IS NULL, NULL, r."some") IS NULL, TRANSFORM(COALESCE(IF(r IS NULL, NULL, r."some"), ARRAY[]), synalog_l0 -> ROW(synalog_l0 IS NULL, COALESCE(synalog_l0 <> synalog_l0, false), CASE WHEN synalog_l0 = synalog_l0 THEN synalog_l0 ELSE 0 END)))) ASC;