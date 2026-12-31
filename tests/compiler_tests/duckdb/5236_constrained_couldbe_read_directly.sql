-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_2_Region AS (SELECT * FROM (
  
    SELECT
      'north' AS name
   UNION ALL
  
    SELECT
      'center' AS name
   UNION ALL
  
    SELECT
      'south' AS name
  
) AS UNUSED_TABLE_NAME  ),
t_3_Color AS (SELECT * FROM (
  
    SELECT
      'red' AS name
   UNION ALL
  
    SELECT
      'green' AS name
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_Region.name AS region,
  t_1_Color.name AS color
FROM
  t_2_Region AS t_0_Region, t_3_Color AS t_1_Color ORDER BY region, color;