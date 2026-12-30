-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (SELECT
  ARRAY_AGG(1) AS synalog_value
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (1 > 5)) AS l,
  (SELECT
  ARRAY_AGG(DISTINCT 1 ORDER BY 1) AS synalog_value
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (1 > 5)) AS s,
  (SELECT
  ARRAY_AGG(1 order by [1][offset(0)]) AS synalog_value
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (1 > 5)) AS a;