-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  ARRAY_LENGTH(GENERATE_ARRAY(0, 0 - 1)) AS a,
  ARRAY_LENGTH(GENERATE_ARRAY(0, -2 - 1)) AS b,
  ARRAY_LENGTH(GENERATE_ARRAY(0, 3 - 1)) AS c;