-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  ARRAY_LENGTH(ARRAY_CONCAT(GENERATE_ARRAY(0, 2 - 1), GENERATE_ARRAY(0, 3 - 1))) AS v;