-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN TYPEOF(- (((7) % (3)))) = 'real' AND TYPEOF(((7) % (3))) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE - (((7) % (3))) END) AS a,
  ((7) % (-3)) AS b;