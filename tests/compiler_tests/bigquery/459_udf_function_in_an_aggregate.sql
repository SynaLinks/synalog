-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SUM(((x_5) * (x_5))) AS t
FROM
  UNNEST(ARRAY[1, 2, 3]) as x_5;