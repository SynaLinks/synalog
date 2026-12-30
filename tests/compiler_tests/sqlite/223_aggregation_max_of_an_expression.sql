-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  MAX((CASE WHEN TYPEOF((x_2.value) * (x_2.value)) = 'real' AND TYPEOF(x_2.value) = 'integer' AND TYPEOF(x_2.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (x_2.value) * (x_2.value) END)) AS m
FROM
  JSON_EACH(JSON_ARRAY(1, -3, 2)) as x_2;