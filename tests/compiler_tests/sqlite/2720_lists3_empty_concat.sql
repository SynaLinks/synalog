-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  JSON_ARRAY_LENGTH(JSON_ARRAY()) AS a,
  JSON_ARRAY_LENGTH(JSON_ARRAY(1, 2)) AS b;