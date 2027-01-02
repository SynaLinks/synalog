-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

CREATE TEMP FUNCTION IF NOT EXISTS synalog_set(l ANY TYPE) AS (IF(l IS NULL, NULL, ARRAY(SELECT x FROM UNNEST(l) AS x GROUP BY x ORDER BY x = x DESC, x)));
WITH t_1_L AS (SELECT
  synalog_set(ARRAY_AGG(x_3)) AS l
FROM
  UNNEST(ARRAY["x", "y", "x"]) as x_3)
SELECT
  ARRAY_LENGTH(t_0_L.l) AS n
FROM
  t_1_L AS t_0_L;