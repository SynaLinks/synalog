-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  MAX(x_2) AS n
FROM
  UNNEST(ARRAY["apple", "pear", "fig"]) as x_2;