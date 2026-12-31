-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_1_City AS (SELECT * FROM (
  
    SELECT
      'fr' AS code,
      'paris' AS city
   UNION ALL
  
    SELECT
      'de' AS code,
      'berlin' AS city
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_City.code AS code,
  t_0_City.city AS city
FROM
  t_1_City AS t_0_City
WHERE
  ('fr' = t_0_City.code);