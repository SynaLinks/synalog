-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  CASE WHEN (((6) * (30)) >= 100) THEN (CASE WHEN TYPEOF(((6) * (30)) * (0.9)) = 'real' AND TYPEOF((6) * (30)) = 'real' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((6) * (30)) * (0.9) END) ELSE ((6) * (30)) END AS t;