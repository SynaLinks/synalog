-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_3.unnested_pod AS d
FROM
  (select unnest(['2023-12-31', '2024-02-01', '2024-03-15']) as unnested_pod) as x_3
WHERE
  (x_3.unnested_pod >= '2024-01-01') ORDER BY d;