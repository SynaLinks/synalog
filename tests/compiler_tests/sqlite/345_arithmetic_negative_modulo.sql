-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN TYPEOF(- ((((7) - (3) * CAST((7) / NULLIF(3, 0) AS INTEGER))))) = 'real' AND TYPEOF((((7) - (3) * CAST((7) / NULLIF(3, 0) AS INTEGER)))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE - ((((7) - (3) * CAST((7) / NULLIF(3, 0) AS INTEGER)))) END) AS a,
  (((7) - (-3) * CAST((7) / NULLIF(-3, 0) AS INTEGER))) AS b;