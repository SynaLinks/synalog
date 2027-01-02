-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x
FROM
  UNNEST(ARRAY[1, 2, 3, 4, 5]) as x_3 ORDER BY x DESC LIMIT 3;