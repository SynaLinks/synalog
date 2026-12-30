-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  LENGTH('ab ') AS n,
  (CASE WHEN TYPEOF((CASE WHEN ('ab ' = 'ab') THEN 1 ELSE 0 END) + (1)) = 'real' AND TYPEOF(CASE WHEN ('ab ' = 'ab') THEN 1 ELSE 0 END) = 'integer' THEN ABS(-9223372036854775807 - 1) /* overflow */ ELSE (CASE WHEN ('ab ' = 'ab') THEN 1 ELSE 0 END) + (1) END) AS d;