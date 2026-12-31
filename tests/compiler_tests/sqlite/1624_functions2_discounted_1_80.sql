-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  CASE WHEN (((1) * (80)) >= 100) THEN (CASE WHEN TYPEOF(((1) * (80)) * (0.9)) = 'real' AND TYPEOF((1) * (80)) = 'real' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE ((1) * (80)) * (0.9) END) ELSE ((1) * (80)) END AS t;