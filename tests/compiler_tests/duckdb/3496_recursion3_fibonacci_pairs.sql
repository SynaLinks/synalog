-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH RECURSIVE t_0_F_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        0 AS a,
        1 AS b,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        1 AS a,
        ((0) + (1)) AS b,
        ((0) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (1 < 20) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((0) + (1)) AS a,
        ((1) + (((0) + (1)))) AS b,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((0) + (1)) < 20) AND
        (((0) + (1)) < 10) AND
        (1 < 20) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((1) + (((0) + (1)))) AS a,
        ((((0) + (1))) + (((1) + (((0) + (1)))))) AS b,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((1) + (((0) + (1)))) < 20) AND
        (((((0) + (1))) + (1)) < 10) AND
        (((0) + (1)) < 20) AND
        (((0) + (1)) < 10) AND
        (1 < 20) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((0) + (1))) + (((1) + (((0) + (1)))))) AS a,
        ((((1) + (((0) + (1))))) + (((((0) + (1))) + (((1) + (((0) + (1)))))))) AS b,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((0) + (1))) + (((1) + (((0) + (1)))))) < 20) AND
        (((((((0) + (1))) + (1))) + (1)) < 10) AND
        (((1) + (((0) + (1)))) < 20) AND
        (((((0) + (1))) + (1)) < 10) AND
        (((0) + (1)) < 20) AND
        (((0) + (1)) < 10) AND
        (1 < 20) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        x_130.unnested_pod AS a,
        ((((((0) + (1))) + (((1) + (((0) + (1))))))) + (x_130.unnested_pod)) AS b,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (select unnest([((((1) + (((0) + (1))))) + (((((0) + (1))) + (((1) + (((0) + (1))))))))]) as unnested_pod) as x_130
      WHERE
        (x_130.unnested_pod < 20) AND
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 10) AND
        (((((0) + (1))) + (((1) + (((0) + (1)))))) < 20) AND
        (((((((0) + (1))) + (1))) + (1)) < 10) AND
        (((1) + (((0) + (1)))) < 20) AND
        (((((0) + (1))) + (1)) < 10) AND
        (((0) + (1)) < 20) AND
        (((0) + (1)) < 10) AND
        (1 < 20) AND
        (0 < 10) AND
        (1 = 0)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_20_F_RecursiveCte.b AS a,
  ((t_20_F_RecursiveCte.a) + (t_20_F_RecursiveCte.b)) AS b,
  ((t_20_F_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_0_F_RecursiveCte AS t_20_F_RecursiveCte
WHERE
  (t_20_F_RecursiveCte.b < 20) AND
  (t_20_F_RecursiveCte.synalog_step < 10))
SELECT
  F_RecursiveCte.a AS a,
  F_RecursiveCte.b AS b
FROM
  t_0_F_RecursiveCte AS F_RecursiveCte
GROUP BY F_RecursiveCte.a, F_RecursiveCte.b ORDER BY a, b;