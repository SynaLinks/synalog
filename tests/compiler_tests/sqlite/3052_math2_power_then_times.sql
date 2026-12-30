-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN TYPEOF((2) * ((POW(3, 2)))) = 'real' AND TYPEOF((POW(3, 2))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (2) * ((POW(3, 2))) END) AS v;