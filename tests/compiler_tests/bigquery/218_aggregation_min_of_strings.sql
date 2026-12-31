-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  MIN(x_2) AS m
FROM
  UNNEST(ARRAY["pear", "apple", "fig"]) as x_2;