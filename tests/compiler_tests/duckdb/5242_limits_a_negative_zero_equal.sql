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
      0.0E0 AS x
   UNION ALL
  
    SELECT
      2 AS i,
      -0.0E0 AS x
   UNION ALL
  
    SELECT
      3 AS i,
      ((0.0E0) * (-1)) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  F.i AS i
FROM
  t_0_F AS F
WHERE
  (F.x = 0) ORDER BY i;