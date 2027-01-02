-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.P;
CREATE TABLE synalog_home.P AS WITH t_0_T AS (SELECT * FROM VALUES
  (1, 5),
  (2, null)
AS UNUSED_TABLE_NAME(i, x))
SELECT
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(COLLECT_LIST(STRUCT(T.x AS v)), s -> s.v) END) AS `some`,
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(COLLECT_LIST(STRUCT(T.i AS v)), s -> s.v) END) AS `all`
FROM
  t_0_T AS T
HAVING COUNT(*) >= 0;

-- Interacting with table synalog_home.P

SELECT * FROM (
SELECT
  STRUCT(P.`all` AS `all`, P.`some` AS `some`) AS r,
  ARRAY(1, 2) AS known
FROM
  synalog_home.P AS P
) AS UNUSED_TABLE_NAME ORDER BY r IS NULL ASC, STRUCT(r IS NULL, STRUCT(r.`all` IS NULL, TRANSFORM(COALESCE(r.`all`, ARRAY()), synalog_l0 -> STRUCT(synalog_l0 IS NULL, COALESCE(synalog_l0, 0)))), STRUCT(r.`some` IS NULL, TRANSFORM(COALESCE(r.`some`, ARRAY()), synalog_l0 -> STRUCT(synalog_l0 IS NULL, COALESCE(synalog_l0, 0))))) ASC;