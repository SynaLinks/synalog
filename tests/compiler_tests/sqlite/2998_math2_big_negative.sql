-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN TYPEOF((CAST(-2147483648 AS INTEGER)) - (1)) = 'real' AND TYPEOF(CAST(-2147483648 AS INTEGER)) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (CAST(-2147483648 AS INTEGER)) - (1) END) AS v;