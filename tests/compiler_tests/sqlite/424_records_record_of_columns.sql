-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN TYPEOF((1) + (2)) = 'real' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (1) + (2) END) AS t;