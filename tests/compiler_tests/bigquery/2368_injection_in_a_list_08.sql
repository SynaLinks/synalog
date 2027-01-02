-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS s
FROM
  UNNEST(ARRAY["/* comment */ x", "other"]) as x_1
WHERE
  (x_1 != "other");