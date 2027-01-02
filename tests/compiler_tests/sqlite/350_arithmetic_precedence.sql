-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN TYPEOF((2) + ((3) * ((POW(4, 2))))) = 'real' AND ((TYPEOF((POW(4, 2))) = 'integer') OR (TYPEOF((3) * ((POW(4, 2)))) = 'real' AND TYPEOF((POW(4, 2))) = 'integer')) THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (2) + ((3) * ((POW(4, 2)))) END) AS v;