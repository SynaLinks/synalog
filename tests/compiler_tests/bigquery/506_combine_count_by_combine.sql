-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (SELECT
  SUM(1) AS synalog_value
FROM
  UNNEST(ARRAY[5, 6, 7]) as x_4) AS n;