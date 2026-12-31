-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  MAX(((x_2) * (x_2))) AS m
FROM
  UNNEST(ARRAY[1, -3, 2]) as x_2;