-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH RECURSIVE t_1_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        0 AS "to",
        0 AS synalog_step
     UNION ALL
    
      SELECT
        ((x_21) + (1)) AS "to",
        ((0) + (1)) AS synalog_step
      FROM
        UNNEST(COALESCE((SELECT ARRAY_AGG(x) FROM GENERATE_SERIES(0, 100 - 1) as x), '{}')) as x_21
      WHERE
        (0 < 25) AND
        (1 = 0) AND
        (x_21 = 0)
     UNION ALL
    
      SELECT
        ((x_37) + (1)) AS "to",
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        UNNEST(COALESCE((SELECT ARRAY_AGG(x) FROM GENERATE_SERIES(0, 100 - 1) as x), '{}')) as x_37, UNNEST(COALESCE((SELECT ARRAY_AGG(x) FROM GENERATE_SERIES(0, 100 - 1) as x), '{}')) as x_43
      WHERE
        (((0) + (1)) < 25) AND
        (0 < 25) AND
        (1 = 0) AND
        (x_37 = ((x_43) + (1))) AND
        (x_43 = 0)
     UNION ALL
    
      SELECT
        ((x_59) + (1)) AS "to",
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        UNNEST(COALESCE((SELECT ARRAY_AGG(x) FROM GENERATE_SERIES(0, 100 - 1) as x), '{}')) as x_59, UNNEST(COALESCE((SELECT ARRAY_AGG(x) FROM GENERATE_SERIES(0, 100 - 1) as x), '{}')) as x_66, UNNEST(COALESCE((SELECT ARRAY_AGG(x) FROM GENERATE_SERIES(0, 100 - 1) as x), '{}')) as x_72
      WHERE
        (((((0) + (1))) + (1)) < 25) AND
        (((0) + (1)) < 25) AND
        (0 < 25) AND
        (1 = 0) AND
        (x_59 = ((x_66) + (1))) AND
        (x_66 = ((x_72) + (1))) AND
        (x_72 = 0)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  ((x_79) + (1)) AS "to",
  ((t_15_Reach_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_1_Reach_RecursiveCte AS t_15_Reach_RecursiveCte, UNNEST(COALESCE((SELECT ARRAY_AGG(x) FROM GENERATE_SERIES(0, 100 - 1) as x), '{}')) as x_79
WHERE
  (t_15_Reach_RecursiveCte.synalog_step < 25) AND
  (t_15_Reach_RecursiveCte."to" = x_79)),
t_0_Reach AS (SELECT
  Reach_RecursiveCte."to" AS "to"
FROM
  t_1_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte."to")
SELECT
  MAX(Reach."to") AS m
FROM
  t_0_Reach AS Reach;