-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_Names AS (SELECT * FROM (
  
    SELECT
      'Alice' AS first,
      'Smith' AS last
   UNION ALL
  
    SELECT
      'Bob' AS first,
      'Jones' AS last
  
) AS UNUSED_TABLE_NAME  )
SELECT
  ((((Names.first) || (' '))) || (Names.last)) AS name
FROM
  t_0_Names AS Names ORDER BY name;