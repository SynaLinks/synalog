-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

DROP TABLE IF EXISTS synalog_home.V;
CREATE TABLE synalog_home.V AS SELECT
  x_1 AS x
FROM
  UNNEST(ARRAY[1, 2]) as x_1;

-- Interacting with table synalog_home.V

SELECT
  ((V.x) * (2)) AS y
FROM
  synalog_home.V AS V ORDER BY y NULLS LAST;