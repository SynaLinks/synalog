-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_10 AS name,
  (("Hello, " || x_10) || "!") AS message
FROM
  UNNEST(ARRAY["Alice", "Bob", "Charlie"]) as x_10 ORDER BY name NULLS LAST;