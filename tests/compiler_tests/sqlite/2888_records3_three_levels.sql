-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  JSON_EXTRACT(JSON_EXTRACT(JSON_OBJECT('b', JSON(JSON_OBJECT('c', 7))), "$.b"), "$.c") AS v;