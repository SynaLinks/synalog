-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

ATTACH DATABASE ':memory:' AS synalog_home;

DROP TABLE IF EXISTS synalog_home.V;
CREATE TABLE synalog_home.V AS SELECT
  x_1.value AS x
FROM
  JSON_EACH(JSON_ARRAY(1, 2)) as x_1;

-- Interacting with table synalog_home.V

SELECT
  (CASE WHEN TYPEOF((V.x) * (2)) = 'real' AND TYPEOF(V.x) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (V.x) * (2) END) AS y
FROM
  synalog_home.V AS V ORDER BY y NULLS LAST;