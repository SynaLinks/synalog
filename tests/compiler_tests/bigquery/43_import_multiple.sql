-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_11 AS x,
  ((x_11) * (2)) AS doubled
FROM
  UNNEST(ARRAY[1, 2, 3, 4, 5]) as x_11
WHERE
  (x_11 > 0) ORDER BY x NULLS LAST;