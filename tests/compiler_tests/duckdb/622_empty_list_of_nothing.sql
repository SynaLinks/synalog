-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_C AS (SELECT
  ARRAY_AGG(x_3.unnested_pod) AS l
FROM
  (select unnest([1]) as unnested_pod) as x_3
WHERE
  (x_3.unnested_pod > 5))
SELECT
  COALESCE(LEN(C.l), 0) AS n
FROM
  t_0_C AS C;