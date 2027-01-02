-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_15 AS x,
  ((x_15) + (5)) AS plus,
  ((x_15) - (3)) AS sub,
  ((x_15) * (2)) AS mul
FROM
  UNNEST(GENERATE_ARRAY(0, 10 - 1)) as x_15
WHERE
  (x_15 > 0) ORDER BY x NULLS LAST;