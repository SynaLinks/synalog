-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_7 AS x
FROM
  UNNEST(ARRAY[1, 2, 3, 4]) as x_7
WHERE
  (((MOD(x_7, NULLIF(2, 0))) = 0) AND (x_7 > 2));