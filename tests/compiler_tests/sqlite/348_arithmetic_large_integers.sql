-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN TYPEOF((((CAST(1024 AS INTEGER)) * (1024)) * (1024)) * (1024)) = 'real' AND TYPEOF(CAST(1024 AS INTEGER)) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (((CAST(1024 AS INTEGER)) * (1024)) * (1024)) * (1024) END) AS v,
  (CASE WHEN TYPEOF((CAST(2147483647 AS INTEGER)) + (1)) = 'real' AND TYPEOF(CAST(2147483647 AS INTEGER)) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (CAST(2147483647 AS INTEGER)) + (1) END) AS w;