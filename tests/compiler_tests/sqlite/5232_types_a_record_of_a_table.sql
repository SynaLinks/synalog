-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  people.id AS id
FROM
  people
WHERE
  (JSON_EXTRACT(people.address, "$.city") = 'Lyon') ORDER BY id NULLS LAST;