-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  MIN(x_2.value) AS lo,
  MAX((CASE WHEN TYPEOF(- ((x_2.value) * (-1))) = 'real' AND TYPEOF(x_2.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE - ((x_2.value) * (-1)) END)) AS hi
FROM
  JSON_EACH(JSON_ARRAY(-3, 1, 3)) as x_2;