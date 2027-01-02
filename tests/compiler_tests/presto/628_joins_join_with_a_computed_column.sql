-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  1 AS x,
  'two' AS s
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (2 = ((1) + (1)));