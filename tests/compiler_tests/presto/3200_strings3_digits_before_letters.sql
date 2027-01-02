-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  '1' AS a,
  'A' AS b,
  'a' AS c
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  ('1' < 'A') AND
  ('A' < 'a');