-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

CREATE TEMP FUNCTION IF NOT EXISTS synalog_set(l ANY TYPE) AS (IF(l IS NULL, NULL, ARRAY(SELECT x FROM UNNEST(l) AS x GROUP BY x ORDER BY x = x DESC, x)));
SELECT * REPLACE(IF(l IS NULL, NULL, STRUCT(l AS synalog_l)) AS l, IF(s IS NULL, NULL, STRUCT(s AS synalog_l)) AS s, IF(a IS NULL, NULL, STRUCT(a AS synalog_l)) AS a) FROM (
SELECT
  (SELECT
  ARRAY_AGG(1) AS synalog_value
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (1 > 5)) AS l,
  (SELECT
  synalog_set(ARRAY_AGG(1)) AS synalog_value
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (1 > 5)) AS s,
  (SELECT
  ARRAY_AGG(1 order by 1 = 1 desc, [1][offset(0)]) AS synalog_value
FROM
  (SELECT 'singleton' as s) as unused_singleton
WHERE
  (1 > 5)) AS a
) AS synalog_rows;