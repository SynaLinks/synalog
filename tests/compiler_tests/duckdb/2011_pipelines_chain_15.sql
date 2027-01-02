-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_33.unnested_pod AS x
FROM
  (select unnest([1, 2, 3, 4, 5, 6, 7, 8]) as unnested_pod) as x_33
WHERE
  (x_33.unnested_pod != 15) AND
  (x_33.unnested_pod != 14) AND
  (x_33.unnested_pod != 13) AND
  (x_33.unnested_pod != 12) AND
  (x_33.unnested_pod != 11) AND
  (x_33.unnested_pod != 10) AND
  (x_33.unnested_pod != 9) AND
  (x_33.unnested_pod != 8) AND
  (x_33.unnested_pod != 7) AND
  (x_33.unnested_pod != 6) AND
  (x_33.unnested_pod != 5) AND
  (x_33.unnested_pod != 4) AND
  (x_33.unnested_pod != 3) AND
  (x_33.unnested_pod != 2) AND
  (x_33.unnested_pod != 1);