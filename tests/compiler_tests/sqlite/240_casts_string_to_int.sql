-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN TYPEOF((SYNALOG_INT64('42')) + (1)) = 'real' AND TYPEOF(SYNALOG_INT64('42')) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (SYNALOG_INT64('42')) + (1) END) AS n;