-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH RECURSIVE t_1_Edge AS (SELECT * FROM (
  
    SELECT
      1 AS "from",
      2 AS "to"
   UNION ALL
  
    SELECT
      2 AS "from",
      3 AS "to"
  
) AS UNUSED_TABLE_NAME  ),
t_0_Reach_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        Edge."to" AS "to",
        0 AS synalog_step
      FROM
        t_1_Edge AS Edge
      WHERE
        (Edge."from" = 1)
     UNION ALL
    
      SELECT
        t_2_Edge."to" AS "to",
        ((0) + (1)) AS synalog_step
      FROM
        t_1_Edge AS t_4_Edge, t_1_Edge AS t_2_Edge
      WHERE
        (0 < 5) AND
        (1 = 0) AND
        (t_4_Edge."from" = 1) AND
        (t_2_Edge."from" = t_4_Edge."to")
     UNION ALL
    
      SELECT
        t_6_Edge."to" AS "to",
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        t_1_Edge AS t_10_Edge, t_1_Edge AS t_8_Edge, t_1_Edge AS t_6_Edge
      WHERE
        (((0) + (1)) < 5) AND
        (0 < 5) AND
        (1 = 0) AND
        (t_6_Edge."from" = t_8_Edge."to") AND
        (t_10_Edge."from" = 1) AND
        (t_8_Edge."from" = t_10_Edge."to")
     UNION ALL
    
      SELECT
        t_12_Edge."to" AS "to",
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_1_Edge AS t_18_Edge, t_1_Edge AS t_16_Edge, t_1_Edge AS t_14_Edge, t_1_Edge AS t_12_Edge
      WHERE
        (((((0) + (1))) + (1)) < 5) AND
        (((0) + (1)) < 5) AND
        (0 < 5) AND
        (1 = 0) AND
        (t_12_Edge."from" = t_14_Edge."to") AND
        (t_14_Edge."from" = t_16_Edge."to") AND
        (t_18_Edge."from" = 1) AND
        (t_16_Edge."from" = t_18_Edge."to")
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_20_Edge."to" AS "to",
  ((t_19_Reach_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_0_Reach_RecursiveCte AS t_19_Reach_RecursiveCte, t_1_Edge AS t_20_Edge
WHERE
  (t_19_Reach_RecursiveCte.synalog_step < 5) AND
  (t_20_Edge."from" = t_19_Reach_RecursiveCte."to"))
SELECT
  Reach_RecursiveCte."to" AS "to"
FROM
  t_0_Reach_RecursiveCte AS Reach_RecursiveCte
GROUP BY Reach_RecursiveCte."to" ORDER BY "to";