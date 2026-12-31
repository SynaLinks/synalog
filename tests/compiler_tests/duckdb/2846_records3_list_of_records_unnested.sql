-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_T AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      [{n: 'a', v: 1}, {n: 'b', v: 2}] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      [{n: 'c', v: 3}] AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  T.k AS k,
  x_3.unnested_pod.n AS n,
  x_3.unnested_pod.v AS v
FROM
  t_0_T AS T, (select unnest(T.l) as unnested_pod) as x_3 ORDER BY k, n;