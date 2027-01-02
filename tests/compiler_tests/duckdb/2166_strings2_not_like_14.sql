-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_1_W AS (SELECT * FROM (
  
    SELECT
      'a_c' AS w
   UNION ALL
  
    SELECT
      'abc' AS w
   UNION ALL
  
    SELECT
      '50%' AS w
   UNION ALL
  
    SELECT
      '500' AS w
   UNION ALL
  
    SELECT
      'x\y' AS w
   UNION ALL
  
    SELECT
      '' AS w
   UNION ALL
  
    SELECT
      'Ab' AS w
   UNION ALL
  
    SELECT
      'a%c' AS w
   UNION ALL
  
    SELECT
      'aXc' AS w
   UNION ALL
  
    SELECT
      'ac' AS w
   UNION ALL
  
    SELECT
      'hello world' AS w
   UNION ALL
  
    SELECT
      '_x' AS w
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_W.w AS w
FROM
  t_1_W AS t_0_W
WHERE
  ((t_0_W.w LIKE '%o w%' ESCAPE '\') = false) ORDER BY w;