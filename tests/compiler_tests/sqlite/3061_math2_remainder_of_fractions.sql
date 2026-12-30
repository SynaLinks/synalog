-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (((7.5) - (2) * CAST((7.5) / NULLIF(2, 0) AS INTEGER))) AS a,
  (CASE WHEN TYPEOF(- ((((7.5) - (2) * CAST((7.5) / NULLIF(2, 0) AS INTEGER))))) = 'real' AND TYPEOF((((7.5) - (2) * CAST((7.5) / NULLIF(2, 0) AS INTEGER)))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE - ((((7.5) - (2) * CAST((7.5) / NULLIF(2, 0) AS INTEGER)))) END) AS b,
  (((5.5) - (2.5) * CAST((5.5) / NULLIF(2.5, 0) AS INTEGER))) AS c;