-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  SUBSTR(x_2.unnested_pod, 1, 7) AS m,
  SUM(1) AS n
FROM
  (select unnest(['2024-01-03', '2024-01-20', '2024-02-11']) as unnested_pod) as x_2
GROUP BY SUBSTR(x_2.unnested_pod, 1, 7) ORDER BY m;