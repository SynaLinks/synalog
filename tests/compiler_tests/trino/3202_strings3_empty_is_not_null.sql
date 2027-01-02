-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  1 AS x,
  LENGTH('') AS n
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  ('' IS NOT null);