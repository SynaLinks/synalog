-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN TYPEOF((SYNALOG_INT64(SUBSTR('2024-06-01', 1, 4))) + (1)) = 'real' AND TYPEOF(SYNALOG_INT64(SUBSTR('2024-06-01', 1, 4))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (SYNALOG_INT64(SUBSTR('2024-06-01', 1, 4))) + (1) END) AS y;