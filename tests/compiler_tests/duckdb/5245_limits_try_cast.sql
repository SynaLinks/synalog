-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_F AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      '12' AS s
   UNION ALL
  
    SELECT
      2 AS i,
      '1.255' AS s
   UNION ALL
  
    SELECT
      3 AS i,
      'abc' AS s
   UNION ALL
  
    SELECT
      4 AS i,
      null AS s
   UNION ALL
  
    SELECT
      5 AS i,
      '12345' AS s
   UNION ALL
  
    SELECT
      6 AS i,
      '9223372036854775807' AS s
   UNION ALL
  
    SELECT
      7 AS i,
      '9223372036854775808' AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  F.i AS i,
  TRY_CAST(CAST(F.s AS VARCHAR) AS BIGINT) AS n,
  TRY_CAST(F.s AS DECIMAL(5,2)) AS x
FROM
  t_0_F AS F ORDER BY i;