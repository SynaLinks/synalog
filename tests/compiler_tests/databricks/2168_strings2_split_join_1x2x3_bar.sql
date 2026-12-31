-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  ARRAY_JOIN(SPLIT("1|2|3", REGEXP_REPLACE("|", '([^a-zA-Z0-9])', '\\\\$1')), "|") AS s;