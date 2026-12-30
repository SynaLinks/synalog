-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1.value AS x,
  (CASE WHEN TYPEOF(- (x_1.value)) = 'real' AND TYPEOF(x_1.value) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE - (x_1.value) END) AS y
FROM
  JSON_EACH(JSON_ARRAY(1, 2, 3)) as x_1 ORDER BY y NULLS LAST;