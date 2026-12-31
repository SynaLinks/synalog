-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_S AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      {name: 'a', xs: [1, 2, 3]} AS r
   UNION ALL
  
    SELECT
      2 AS k,
      {name: 'b', xs: [4]} AS r
   UNION ALL
  
    SELECT
      3 AS k,
      {name: 'c', xs: []} AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  S.r.name AS name,
  SUM(x_1.unnested_pod) AS t
FROM
  t_0_S AS S, (select unnest(S.r.xs) as unnested_pod) as x_1
GROUP BY S.r.name ORDER BY name;