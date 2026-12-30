-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN TYPEOF(((CAST(65536 AS INTEGER)) * (65536)) * (3)) = 'real' AND TYPEOF(CAST(65536 AS INTEGER)) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((CAST(65536 AS INTEGER)) * (65536)) * (3) END) AS v;