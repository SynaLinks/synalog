-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x
FROM
  UNNEST(ARRAY[5, 6]) as x_3
WHERE
  NOT (x_3 IN UNNEST(ARRAY[5, 6])) ORDER BY x NULLS LAST;