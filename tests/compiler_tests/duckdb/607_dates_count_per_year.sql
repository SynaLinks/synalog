-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  SUBSTR(x_2.unnested_pod, 1, 4) AS y,
  SUM(1) AS n
FROM
  (select unnest(['2024-01-01', '2023-05-05', '2024-12-31']) as unnested_pod) as x_2
GROUP BY SUBSTR(x_2.unnested_pod, 1, 4) ORDER BY y;