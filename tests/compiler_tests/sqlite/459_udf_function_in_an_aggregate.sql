-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM((CASE WHEN TYPEOF((x_5.value) * (x_5.value)) = 'real' AND TYPEOF(x_5.value) = 'integer' AND TYPEOF(x_5.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_5.value) * (x_5.value) END)) AS t
FROM
  JSON_EACH(JSON_ARRAY(1, 2, 3)) as x_5;