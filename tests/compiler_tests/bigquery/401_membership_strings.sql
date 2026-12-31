-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_2 AS s
FROM
  UNNEST(ARRAY["b", "c"]) as x_2, UNNEST(ARRAY["a", "b"]) as x_4
WHERE
  (x_4 = x_2);