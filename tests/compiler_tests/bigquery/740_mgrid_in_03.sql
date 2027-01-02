-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_2 AS x
FROM
  UNNEST(ARRAY[5, 6]) as x_2, UNNEST(ARRAY[5, 6]) as x_4
WHERE
  (x_4 = x_2) ORDER BY x NULLS LAST;