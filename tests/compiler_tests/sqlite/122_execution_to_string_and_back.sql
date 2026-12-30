-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  SYNALOG_NUMBER_TEXT(12) AS s,
  (CASE WHEN TYPEOF((SYNALOG_INT64('12')) + (1)) = 'real' AND TYPEOF(SYNALOG_INT64('12')) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (SYNALOG_INT64('12')) + (1) END) AS n;