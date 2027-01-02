-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  1 AS a,
  2 AS b,
  3 AS c
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (CAST(null AS INT64) = CAST(null AS INT64));