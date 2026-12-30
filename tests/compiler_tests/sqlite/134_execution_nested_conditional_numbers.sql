-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_4.value AS x,
  CASE WHEN (x_4.value < 0) THEN (CASE WHEN TYPEOF(- (x_4.value)) = 'real' AND TYPEOF(x_4.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE - (x_4.value) END) ELSE x_4.value END AS a
FROM
  JSON_EACH(JSON_ARRAY(2, -3)) as x_4 ORDER BY x NULLS LAST;