-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  MIN(x_2) AS d
FROM
  UNNEST(ARRAY["2024-01-01", "2022-07-04", "2023-03-03"]) as x_2;