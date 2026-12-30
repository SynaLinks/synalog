-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_P AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      {name: 'a', score: 1.5E0, tags: ['x']} AS r
   UNION ALL
  
    SELECT
      2 AS id,
      {name: 'b', score: null, tags: []} AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P.id AS id,
  P.r.name AS name,
  LEN(P.r.tags) AS n,
  P.r.score AS s
FROM
  t_0_P AS P ORDER BY id;