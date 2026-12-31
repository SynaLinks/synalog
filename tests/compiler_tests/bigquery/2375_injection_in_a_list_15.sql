-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS s
FROM
  UNNEST(ARRAY["');ATTACH DATABASE 'x' AS y;--", "other"]) as x_1
WHERE
  (x_1 != "other");