-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH RECURSIVE t_1_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      1 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_P_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        E.b AS n,
        1 AS l,
        0 AS synalog_step
      FROM
        t_1_E AS E
      WHERE
        (E.a = 1)
     UNION ALL
    
      SELECT
        t_2_E.b AS n,
        ((1) + (1)) AS l,
        ((0) + (1)) AS synalog_step
      FROM
        t_1_E AS t_4_E, t_1_E AS t_2_E
      WHERE
        (1 < 3) AND
        (0 < 5) AND
        (1 = 0) AND
        (t_4_E.a = 1) AND
        (t_2_E.a = t_4_E.b)
     UNION ALL
    
      SELECT
        t_6_E.b AS n,
        ((((1) + (1))) + (1)) AS l,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        t_1_E AS t_10_E, t_1_E AS t_8_E, t_1_E AS t_6_E
      WHERE
        (((1) + (1)) < 3) AND
        (((0) + (1)) < 5) AND
        (1 < 3) AND
        (0 < 5) AND
        (1 = 0) AND
        (t_6_E.a = t_8_E.b) AND
        (t_10_E.a = 1) AND
        (t_8_E.a = t_10_E.b)
     UNION ALL
    
      SELECT
        t_12_E.b AS n,
        ((((((1) + (1))) + (1))) + (1)) AS l,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_1_E AS t_18_E, t_1_E AS t_16_E, t_1_E AS t_14_E, t_1_E AS t_12_E
      WHERE
        (((((1) + (1))) + (1)) < 3) AND
        (((((0) + (1))) + (1)) < 5) AND
        (((1) + (1)) < 3) AND
        (((0) + (1)) < 5) AND
        (1 < 3) AND
        (0 < 5) AND
        (1 = 0) AND
        (t_12_E.a = t_14_E.b) AND
        (t_14_E.a = t_16_E.b) AND
        (t_18_E.a = 1) AND
        (t_16_E.a = t_18_E.b)
     UNION ALL
    
      SELECT
        t_20_E.b AS n,
        ((((((((1) + (1))) + (1))) + (1))) + (1)) AS l,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_1_E AS t_28_E, t_1_E AS t_26_E, t_1_E AS t_24_E, t_1_E AS t_22_E, t_1_E AS t_20_E
      WHERE
        (((((((1) + (1))) + (1))) + (1)) < 3) AND
        (((((((0) + (1))) + (1))) + (1)) < 5) AND
        (((((1) + (1))) + (1)) < 3) AND
        (((((0) + (1))) + (1)) < 5) AND
        (((1) + (1)) < 3) AND
        (((0) + (1)) < 5) AND
        (1 < 3) AND
        (0 < 5) AND
        (1 = 0) AND
        (t_20_E.a = t_22_E.b) AND
        (t_22_E.a = t_24_E.b) AND
        (t_24_E.a = t_26_E.b) AND
        (t_28_E.a = 1) AND
        (t_26_E.a = t_28_E.b)
     UNION ALL
    
      SELECT
        t_30_E.b AS n,
        ((((((((((1) + (1))) + (1))) + (1))) + (1))) + (1)) AS l,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_1_E AS t_40_E, t_1_E AS t_38_E, t_1_E AS t_36_E, t_1_E AS t_34_E, t_1_E AS t_32_E, t_1_E AS t_30_E
      WHERE
        (((((((((1) + (1))) + (1))) + (1))) + (1)) < 3) AND
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 5) AND
        (((((((1) + (1))) + (1))) + (1)) < 3) AND
        (((((((0) + (1))) + (1))) + (1)) < 5) AND
        (((((1) + (1))) + (1)) < 3) AND
        (((((0) + (1))) + (1)) < 5) AND
        (((1) + (1)) < 3) AND
        (((0) + (1)) < 5) AND
        (1 < 3) AND
        (0 < 5) AND
        (1 = 0) AND
        (t_30_E.a = t_32_E.b) AND
        (t_32_E.a = t_34_E.b) AND
        (t_34_E.a = t_36_E.b) AND
        (t_36_E.a = t_38_E.b) AND
        (t_40_E.a = 1) AND
        (t_38_E.a = t_40_E.b)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_42_E.b AS n,
  ((t_41_P_RecursiveCte.l) + (1)) AS l,
  ((t_41_P_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_0_P_RecursiveCte AS t_41_P_RecursiveCte, t_1_E AS t_42_E
WHERE
  (t_41_P_RecursiveCte.l < 3) AND
  (t_41_P_RecursiveCte.synalog_step < 5) AND
  (t_42_E.a = t_41_P_RecursiveCte.n))
SELECT
  P_RecursiveCte.n AS n,
  P_RecursiveCte.l AS l
FROM
  t_0_P_RecursiveCte AS P_RecursiveCte
GROUP BY P_RecursiveCte.n, P_RecursiveCte.l ORDER BY n, l;