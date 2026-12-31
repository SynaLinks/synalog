-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS s
FROM
  UNNEST(ARRAY["a'b", "x\\\\'y", "plain", "); DROP"]) as x_1 ORDER BY s NULLS LAST;