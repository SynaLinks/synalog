-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (SELECT
  SUM(x_3) AS synalog_value
FROM
  UNNEST(ARRAY[1, 2, 3]) as x_3) AS total,
  "x" AS t;