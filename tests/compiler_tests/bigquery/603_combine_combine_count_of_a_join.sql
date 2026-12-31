-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (SELECT
  SUM(1) AS synalog_value
FROM
  UNNEST(ARRAY[1, 2, 3]) as x_5, UNNEST(ARRAY[2, 3, 4]) as x_7
WHERE
  (x_7 = x_5)) AS n;