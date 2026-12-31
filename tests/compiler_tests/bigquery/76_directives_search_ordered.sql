-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_1 AS name
FROM
  UNNEST(ARRAY["rome", "paris", "oslo"]) as x_1 ORDER BY name NULLS LAST;