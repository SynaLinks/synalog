-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  2 AS x
FROM
  UNNEST(ARRAY[1, 2]) as x_3
WHERE
  (2 > 1) AND
  (x_3 = 2);