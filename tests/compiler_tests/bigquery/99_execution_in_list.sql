-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x
FROM
  UNNEST(ARRAY[1, 2, 3, 4]) as x_3
WHERE
  (x_3 IN UNNEST(ARRAY[2, 4])) ORDER BY x NULLS LAST;