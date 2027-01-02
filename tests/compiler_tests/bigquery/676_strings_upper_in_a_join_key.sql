-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  "Paris" AS c,
  "FR" AS k
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (UPPER("Paris") = "PARIS");