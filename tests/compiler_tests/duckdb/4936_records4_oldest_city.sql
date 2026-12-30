-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_1_P AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      {age: 31, home: {city: 'paris'}, name: 'ann', tags: ['a', 'b']} AS r
   UNION ALL
  
    SELECT
      2 AS id,
      {age: null, home: {city: 'oslo'}, name: 'bob', tags: []} AS r
   UNION ALL
  
    SELECT
      3 AS id,
      {age: 45, home: {city: 'paris'}, name: 'cid', tags: ['c']} AS r
   UNION ALL
  
    SELECT
      4 AS id,
      {age: 22, home: {city: null}, name: 'dee', tags: ['a']} AS r
   UNION ALL
  
    SELECT
      5 AS id,
      {age: 38, home: {city: 'rome'}, name: 'eve', tags: ['b', 'c', 'd']} AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  argmax(struct_pack(item := P.r.home.city), (P.r.age IS NOT NULL, P.r.age, P.r.home.city IS NOT NULL, P.r.home.city)).item AS c
FROM
  t_1_P AS P
WHERE
  (P.r.age IS NOT null);