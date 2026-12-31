-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  (CASE WHEN 0 < 0 THEN NULL ELSE array_extract(x_29.unnested_pod.args, CAST(0 + 1 AS BIGINT)) END) AS region,
  (CASE WHEN 1 < 0 THEN NULL ELSE array_extract(x_29.unnested_pod.args, CAST(1 + 1 AS BIGINT)) END) AS color,
  SUM(1) AS n
FROM
  (select unnest(Clingo('', ['Region', 'Color', 'Border', 'Paint', 'Bad'], [])) as unnested_pod) as x_26, (select unnest(x_26.unnested_pod.model) as unnested_pod) as x_29
WHERE
  (x_29.unnested_pod.predicate = 'Paint')
GROUP BY (CASE WHEN 0 < 0 THEN NULL ELSE array_extract(x_29.unnested_pod.args, CAST(0 + 1 AS BIGINT)) END), (CASE WHEN 1 < 0 THEN NULL ELSE array_extract(x_29.unnested_pod.args, CAST(1 + 1 AS BIGINT)) END) ORDER BY region, color;