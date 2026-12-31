-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH RECURSIVE t_0_P_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        1 AS x,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        ((1) * (2)) AS x,
        ((0) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((1) * (2)) < 1000) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((1) * (2))) * (2)) AS x,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((1) * (2))) * (2)) < 1000) AND
        (((0) + (1)) < 10) AND
        (((1) * (2)) < 1000) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((1) * (2))) * (2))) * (2)) AS x,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((((1) * (2))) * (2))) * (2)) < 1000) AND
        (((((0) + (1))) + (1)) < 10) AND
        (((((1) * (2))) * (2)) < 1000) AND
        (((0) + (1)) < 10) AND
        (((1) * (2)) < 1000) AND
        (0 < 10) AND
        (1 = 0)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  ((t_9_P_RecursiveCte.x) * (2)) AS x,
  ((t_9_P_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_0_P_RecursiveCte AS t_9_P_RecursiveCte
WHERE
  (((t_9_P_RecursiveCte.x) * (2)) < 1000) AND
  (t_9_P_RecursiveCte.synalog_step < 10))
SELECT
  P_RecursiveCte.x AS x
FROM
  t_0_P_RecursiveCte AS P_RecursiveCte
GROUP BY P_RecursiveCte.x ORDER BY x;