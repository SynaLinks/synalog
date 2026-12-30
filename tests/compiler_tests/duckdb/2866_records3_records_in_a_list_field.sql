-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      {items: [{n: 'p'}, {n: 'q'}], name: 'a'} AS r
   UNION ALL
  
    SELECT
      {items: [{n: 'r'}], name: 'b'} AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  T.r.name AS name,
  x_1.unnested_pod.n AS item
FROM
  t_0_T AS T, (select unnest(T.r.items) as unnested_pod) as x_1 ORDER BY name, item;