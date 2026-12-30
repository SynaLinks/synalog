-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      {l: [], n: 'a'} AS r
   UNION ALL
  
    SELECT
      2 AS k,
      {l: [7, 8], n: 'b'} AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_R.k AS k,
  t_0_R.r.n AS n,
  LEN(t_0_R.r.l) AS c
FROM
  t_1_R AS t_0_R ORDER BY k;