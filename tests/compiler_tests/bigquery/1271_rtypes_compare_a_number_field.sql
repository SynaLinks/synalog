-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS n
FROM
  UNNEST(ARRAY[100, 9, 10]) as x_1
WHERE
  (x_1 > 9) ORDER BY n NULLS LAST;