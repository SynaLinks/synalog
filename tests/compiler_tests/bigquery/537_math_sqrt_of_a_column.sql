-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x,
  SQRT(x_3) AS r
FROM
  UNNEST(ARRAY[4, 9]) as x_3 ORDER BY x NULLS LAST;