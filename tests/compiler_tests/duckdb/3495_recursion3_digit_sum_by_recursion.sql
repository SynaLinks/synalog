-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH RECURSIVE t_2_S_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        98765 AS rest,
        0 AS sum,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        (98765) // NULLIF(10, 0) AS rest,
        ((0) + (((98765) % NULLIF(10, 0)))) AS sum,
        ((0) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (98765 > 0) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((98765) // NULLIF(10, 0)) // NULLIF(10, 0) AS rest,
        ((((0) + (((98765) % NULLIF(10, 0))))) + ((((98765) // NULLIF(10, 0)) % NULLIF(10, 0)))) AS sum,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        ((98765) // NULLIF(10, 0) > 0) AND
        (((0) + (1)) < 10) AND
        (98765 > 0) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        (((98765) // NULLIF(10, 0)) // NULLIF(10, 0)) // NULLIF(10, 0) AS rest,
        ((((((0) + (((98765) % NULLIF(10, 0))))) + ((((98765) // NULLIF(10, 0)) % NULLIF(10, 0))))) + (((((98765) // NULLIF(10, 0)) // NULLIF(10, 0)) % NULLIF(10, 0)))) AS sum,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((98765) // NULLIF(10, 0)) // NULLIF(10, 0) > 0) AND
        (((((0) + (1))) + (1)) < 10) AND
        ((98765) // NULLIF(10, 0) > 0) AND
        (((0) + (1)) < 10) AND
        (98765 > 0) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((98765) // NULLIF(10, 0)) // NULLIF(10, 0)) // NULLIF(10, 0)) // NULLIF(10, 0) AS rest,
        ((((((((0) + (((98765) % NULLIF(10, 0))))) + ((((98765) // NULLIF(10, 0)) % NULLIF(10, 0))))) + (((((98765) // NULLIF(10, 0)) // NULLIF(10, 0)) % NULLIF(10, 0))))) + ((((((98765) // NULLIF(10, 0)) // NULLIF(10, 0)) // NULLIF(10, 0)) % NULLIF(10, 0)))) AS sum,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        ((((98765) // NULLIF(10, 0)) // NULLIF(10, 0)) // NULLIF(10, 0) > 0) AND
        (((((((0) + (1))) + (1))) + (1)) < 10) AND
        (((98765) // NULLIF(10, 0)) // NULLIF(10, 0) > 0) AND
        (((((0) + (1))) + (1)) < 10) AND
        ((98765) // NULLIF(10, 0) > 0) AND
        (((0) + (1)) < 10) AND
        (98765 > 0) AND
        (0 < 10) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        (((((98765) // NULLIF(10, 0)) // NULLIF(10, 0)) // NULLIF(10, 0)) // NULLIF(10, 0)) // NULLIF(10, 0) AS rest,
        ((((((((((0) + (((98765) % NULLIF(10, 0))))) + ((((98765) // NULLIF(10, 0)) % NULLIF(10, 0))))) + (((((98765) // NULLIF(10, 0)) // NULLIF(10, 0)) % NULLIF(10, 0))))) + ((((((98765) // NULLIF(10, 0)) // NULLIF(10, 0)) // NULLIF(10, 0)) % NULLIF(10, 0))))) + (((((((98765) // NULLIF(10, 0)) // NULLIF(10, 0)) // NULLIF(10, 0)) // NULLIF(10, 0)) % NULLIF(10, 0)))) AS sum,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (((((98765) // NULLIF(10, 0)) // NULLIF(10, 0)) // NULLIF(10, 0)) // NULLIF(10, 0) > 0) AND
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 10) AND
        ((((98765) // NULLIF(10, 0)) // NULLIF(10, 0)) // NULLIF(10, 0) > 0) AND
        (((((((0) + (1))) + (1))) + (1)) < 10) AND
        (((98765) // NULLIF(10, 0)) // NULLIF(10, 0) > 0) AND
        (((((0) + (1))) + (1)) < 10) AND
        ((98765) // NULLIF(10, 0) > 0) AND
        (((0) + (1)) < 10) AND
        (98765 > 0) AND
        (0 < 10) AND
        (1 = 0)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  (t_22_S_RecursiveCte.rest) // NULLIF(10, 0) AS rest,
  ((t_22_S_RecursiveCte.sum) + (((t_22_S_RecursiveCte.rest) % NULLIF(10, 0)))) AS sum,
  ((t_22_S_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_2_S_RecursiveCte AS t_22_S_RecursiveCte
WHERE
  (t_22_S_RecursiveCte.rest > 0) AND
  (t_22_S_RecursiveCte.synalog_step < 10)),
t_1_S AS (SELECT
  S_RecursiveCte.rest AS rest,
  S_RecursiveCte.sum AS sum
FROM
  t_2_S_RecursiveCte AS S_RecursiveCte
GROUP BY S_RecursiveCte.rest, S_RecursiveCte.sum)
SELECT
  t_0_S.sum AS s
FROM
  t_1_S AS t_0_S
WHERE
  (t_0_S.rest = 0);