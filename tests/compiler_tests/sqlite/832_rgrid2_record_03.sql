-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN TYPEOF((JSON_EXTRACT(JSON_OBJECT('m', 4), "$.m")) * (2)) = 'real' AND TYPEOF(JSON_EXTRACT(JSON_OBJECT('m', 4), "$.m")) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (JSON_EXTRACT(JSON_OBJECT('m', 4), "$.m")) * (2) END) AS v;