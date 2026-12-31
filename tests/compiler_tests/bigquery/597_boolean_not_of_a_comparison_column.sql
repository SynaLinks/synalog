-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_6 AS x
FROM
  UNNEST(ARRAY[2, 7]) as x_6
WHERE
  NOT (x_6 > 5);