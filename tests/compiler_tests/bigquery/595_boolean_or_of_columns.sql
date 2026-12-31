-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_7 AS x
FROM
  UNNEST(ARRAY[1, 2, 3, 4]) as x_7
WHERE
  ((x_7 < 2) OR (x_7 > 3)) ORDER BY x NULLS LAST;