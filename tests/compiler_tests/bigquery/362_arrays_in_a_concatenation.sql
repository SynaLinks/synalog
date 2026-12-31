-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS x
FROM
  UNNEST(ARRAY_CONCAT(ARRAY[1, 2], ARRAY[3])) as x_1 ORDER BY x NULLS LAST;