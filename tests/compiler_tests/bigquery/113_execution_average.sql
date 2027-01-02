-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  AVG(x_2) AS m
FROM
  UNNEST(ARRAY[1, 2, 3, 4]) as x_2;