-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  COUNT(DISTINCT x_2) AS n
FROM
  UNNEST(ARRAY[1, 1, 2]) as x_2;