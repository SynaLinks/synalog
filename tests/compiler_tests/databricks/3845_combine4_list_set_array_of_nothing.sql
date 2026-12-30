-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (SELECT
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(COLLECT_LIST(STRUCT(1 AS v)), s -> s.v) END) AS synalog_value
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (1 > 5)) AS l,
  (SELECT
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE ARRAY_SORT(ARRAY_DISTINCT(TRANSFORM(COLLECT_LIST(STRUCT(1 AS v)), s -> s.v))) END) AS synalog_value
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (1 > 5)) AS s,
  (SELECT
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(ARRAY_SORT(COLLECT_LIST(STRUCT(1 IS NULL AS missing, 1 AS arg, 1 AS value))), s -> s.value) END) AS synalog_value
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (1 > 5)) AS a;