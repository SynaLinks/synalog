-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_V AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      '2024-01-01' AS d
   UNION ALL
  
    SELECT
      'a' AS g,
      '2024-05-01' AS d
   UNION ALL
  
    SELECT
      'b' AS g,
      '2023-01-01' AS d
  
) AS UNUSED_TABLE_NAME  )
SELECT
  V.g AS g,
  MAX(V.d) AS d
FROM
  t_0_V AS V
GROUP BY V.g ORDER BY g;