-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_8_V AS (SELECT * FROM (
  
    SELECT
      3 AS k,
      'b' AS n
   UNION ALL
  
    SELECT
      1 AS k,
      'c' AS n
   UNION ALL
  
    SELECT
      2 AS k,
      'a' AS n
  
) AS UNUSED_TABLE_NAME  ),
t_5_L AS (SELECT
  ARRAY_AGG({n: V.n} order by V.k) AS l
FROM
  t_8_V AS V),
t_0_J AS (SELECT
  ARRAY_AGG((CASE WHEN x_12.unnested_pod < 0 THEN NULL ELSE array_extract(t_4_L.l, CAST(x_12.unnested_pod + 1 AS BIGINT)) END).n order by x_12.unnested_pod) AS s
FROM
  t_5_L AS t_4_L, (select unnest(Range(LEN(t_4_L.l))) as unnested_pod) as x_12)
SELECT
  (CASE WHEN J.s IS NOT NULL AND '-' IS NOT NULL THEN COALESCE(ARRAY_TO_STRING(J.s, '-'), '') END) AS s
FROM
  t_0_J AS J;