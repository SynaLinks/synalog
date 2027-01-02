-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_JsonData AS (SELECT * FROM (
  
    SELECT
      'Alice' AS col0,
      30 AS col1
   UNION ALL
  
    SELECT
      'Bob' AS col0,
      25 AS col1
  
) AS UNUSED_TABLE_NAME  )
SELECT
  JsonData.col0 AS col0,
  JsonData.col1 AS col1
FROM
  t_0_JsonData AS JsonData ORDER BY col0;