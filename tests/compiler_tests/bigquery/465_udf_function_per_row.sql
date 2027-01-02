-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_7 AS x,
  ((((2) * (x_7))) + (1)) AS y
FROM
  UNNEST(ARRAY[1, 2, 3]) as x_7 ORDER BY x NULLS LAST;