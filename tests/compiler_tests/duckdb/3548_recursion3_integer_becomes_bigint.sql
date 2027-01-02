-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH RECURSIVE t_1_S_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        0 AS i,
        1 AS v,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        ((0) + (1)) AS i,
        ((CAST(1 AS BIGINT)) * (2)) AS v,
        ((0) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (0 < 32) AND
        (0 < 5000) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((0) + (1))) + (1)) AS i,
        ((CAST(ROUND(((CAST(1 AS BIGINT)) * (2))) AS BIGINT)) * (2)) AS v,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((0) + (1)) < 32) AND
        (((0) + (1)) < 5000) AND
        (0 < 32) AND
        (0 < 5000) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((0) + (1))) + (1))) + (1)) AS i,
        ((CAST(ROUND(((CAST(ROUND(((CAST(1 AS BIGINT)) * (2))) AS BIGINT)) * (2))) AS BIGINT)) * (2)) AS v,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((0) + (1))) + (1)) < 32) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 32) AND
        (((0) + (1)) < 5000) AND
        (0 < 32) AND
        (0 < 5000) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS i,
        ((CAST(ROUND(((CAST(ROUND(((CAST(ROUND(((CAST(1 AS BIGINT)) * (2))) AS BIGINT)) * (2))) AS BIGINT)) * (2))) AS BIGINT)) * (2)) AS v,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((((0) + (1))) + (1))) + (1)) < 32) AND
        (((((((0) + (1))) + (1))) + (1)) < 5000) AND
        (((((0) + (1))) + (1)) < 32) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 32) AND
        (((0) + (1)) < 5000) AND
        (0 < 32) AND
        (0 < 5000) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS i,
        ((CAST(ROUND(((CAST(ROUND(((CAST(ROUND(((CAST(ROUND(((CAST(1 AS BIGINT)) * (2))) AS BIGINT)) * (2))) AS BIGINT)) * (2))) AS BIGINT)) * (2))) AS BIGINT)) * (2)) AS v,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 32) AND
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 5000) AND
        (((((((0) + (1))) + (1))) + (1)) < 32) AND
        (((((((0) + (1))) + (1))) + (1)) < 5000) AND
        (((((0) + (1))) + (1)) < 32) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 32) AND
        (((0) + (1)) < 5000) AND
        (0 < 32) AND
        (0 < 5000) AND
        (1 = 0)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  ((t_21_S_RecursiveCte.i) + (1)) AS i,
  ((CAST(ROUND(t_21_S_RecursiveCte.v) AS BIGINT)) * (2)) AS v,
  ((t_21_S_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_1_S_RecursiveCte AS t_21_S_RecursiveCte
WHERE
  (t_21_S_RecursiveCte.i < 32) AND
  (t_21_S_RecursiveCte.synalog_step < 5000)),
t_0_S AS (SELECT
  S_RecursiveCte.i AS i,
  S_RecursiveCte.v AS v
FROM
  t_1_S_RecursiveCte AS S_RecursiveCte
GROUP BY S_RecursiveCte.i, S_RecursiveCte.v)
SELECT
  S.v AS v
FROM
  t_0_S AS S
WHERE
  (S.i = 32);