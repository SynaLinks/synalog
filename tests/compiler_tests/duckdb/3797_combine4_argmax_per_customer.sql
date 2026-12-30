-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_2_O AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'ann' AS c,
      30 AS amt
   UNION ALL
  
    SELECT
      2 AS id,
      'ann' AS c,
      12 AS amt
   UNION ALL
  
    SELECT
      3 AS id,
      'bob' AS c,
      50 AS amt
   UNION ALL
  
    SELECT
      4 AS id,
      'cid' AS c,
      7 AS amt
   UNION ALL
  
    SELECT
      5 AS id,
      'cid' AS c,
      7 AS amt
   UNION ALL
  
    SELECT
      6 AS id,
      'cid' AS c,
      40 AS amt
   UNION ALL
  
    SELECT
      7 AS id,
      'bob' AS c,
      5 AS amt
  
) AS UNUSED_TABLE_NAME  ),
t_3_C AS (SELECT * FROM (
  
    SELECT
      'ann' AS c
   UNION ALL
  
    SELECT
      'bob' AS c
   UNION ALL
  
    SELECT
      'cid' AS c
   UNION ALL
  
    SELECT
      'dee' AS c
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_C.c AS c,
  (SELECT
  argmax(struct_pack(item := (CASE WHEN x_10.unnested_pod = 0 THEN {arg: O.id, value: O.amt} ELSE NULL END).arg), ((CASE WHEN x_10.unnested_pod = 0 THEN {arg: O.id, value: O.amt} ELSE NULL END).value IS NOT NULL, (CASE WHEN x_10.unnested_pod = 0 THEN {arg: O.id, value: O.amt} ELSE NULL END).value, (CASE WHEN x_10.unnested_pod = 0 THEN {arg: O.id, value: O.amt} ELSE NULL END).arg IS NOT NULL, (CASE WHEN x_10.unnested_pod = 0 THEN {arg: O.id, value: O.amt} ELSE NULL END).arg)).item AS synalog_value
FROM
  t_2_O AS O, (select unnest([0]) as unnested_pod) as x_10
WHERE
  (O.c = t_0_C.c)) AS best
FROM
  t_3_C AS t_0_C ORDER BY c;