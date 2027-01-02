-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (SELECT
  MIN(x_4) AS synalog_value
FROM
  UNNEST(ARRAY["bee", "ant", "cat"]) as x_4) AS m;