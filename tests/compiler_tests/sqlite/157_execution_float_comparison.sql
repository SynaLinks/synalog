-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  1 AS x
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (ABS((CAST(0.1 AS REAL) + ((CAST(0.2 AS REAL) - (0.3))))) < 0.000001);