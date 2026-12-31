-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_Person AS (SELECT * FROM (
  
    SELECT
      'John' AS col0,
      'Doe' AS col1
   UNION ALL
  
    SELECT
      'Jane' AS col0,
      'Smith' AS col1
   UNION ALL
  
    SELECT
      'Bob' AS col0,
      '' AS col1
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Person.col0 AS first,
  Person.col1 AS last,
  ((((Person.col0) || (' '))) || (Person.col1)) AS full_name
FROM
  t_0_Person AS Person ORDER BY full_name;