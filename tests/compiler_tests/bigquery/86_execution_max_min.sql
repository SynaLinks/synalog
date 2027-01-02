-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  MIN(x_2) AS lo,
  MAX(x_2) AS hi
FROM
  UNNEST(ARRAY[4, 1, 9, 7]) as x_2;