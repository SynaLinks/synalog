-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_7 AS x,
  ((x_7) + (1)) AS y
FROM
  UNNEST(ARRAY[1, 2]) as x_7 ORDER BY x NULLS LAST;