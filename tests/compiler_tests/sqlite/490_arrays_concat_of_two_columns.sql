-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  JSON_ARRAY_LENGTH(ARRAY_CONCAT(JSON_ARRAY(1, 2), JSON_ARRAY(3))) AS n;