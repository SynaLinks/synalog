-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH RECURSIVE t_3_Link AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b,
      'red' AS c
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b,
      'red' AS c
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b,
      'blue' AS c
   UNION ALL
  
    SELECT
      4 AS a,
      5 AS b,
      'red' AS c
   UNION ALL
  
    SELECT
      2 AS a,
      5 AS b,
      'blue' AS c
   UNION ALL
  
    SELECT
      5 AS a,
      6 AS b,
      'blue' AS c
  
) AS UNUSED_TABLE_NAME  ),
t_1_Reach_RecursiveCte_f1 AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        Link.a AS a,
        Link.b AS b,
        0 AS synalog_step
      FROM
        t_3_Link AS Link
      WHERE
        (Link.c = 'blue')
     UNION ALL
    
      SELECT
        t_8_Link.a AS a,
        t_6_Link.b AS b,
        ((0) + (1)) AS synalog_step
      FROM
        t_3_Link AS t_8_Link, t_3_Link AS t_6_Link
      WHERE
        (0 < 5000) AND
        (1 = 0) AND
        (t_6_Link.c = 'blue') AND
        (t_6_Link.a = t_8_Link.b) AND
        (t_8_Link.c = 'blue')
     UNION ALL
    
      SELECT
        t_17_Link.a AS a,
        t_13_Link.b AS b,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        t_3_Link AS t_17_Link, t_3_Link AS t_15_Link, t_3_Link AS t_13_Link
      WHERE
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_13_Link.a = t_15_Link.b) AND
        (t_13_Link.c = 'blue') AND
        (t_15_Link.c = 'blue') AND
        (t_15_Link.a = t_17_Link.b) AND
        (t_17_Link.c = 'blue')
     UNION ALL
    
      SELECT
        t_29_Link.a AS a,
        t_22_Link.b AS b,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_3_Link AS t_29_Link, t_3_Link AS t_27_Link, t_3_Link AS t_25_Link, t_3_Link AS t_22_Link
      WHERE
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_22_Link.a = t_25_Link.b) AND
        (t_22_Link.c = 'blue') AND
        (t_25_Link.a = t_27_Link.b) AND
        (t_25_Link.c = 'blue') AND
        (t_27_Link.c = 'blue') AND
        (t_27_Link.a = t_29_Link.b) AND
        (t_29_Link.c = 'blue')
     UNION ALL
    
      SELECT
        t_44_Link.a AS a,
        t_34_Link.b AS b,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_3_Link AS t_44_Link, t_3_Link AS t_42_Link, t_3_Link AS t_40_Link, t_3_Link AS t_37_Link, t_3_Link AS t_34_Link
      WHERE
        (((((((0) + (1))) + (1))) + (1)) < 5000) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_34_Link.a = t_37_Link.b) AND
        (t_34_Link.c = 'blue') AND
        (t_37_Link.a = t_40_Link.b) AND
        (t_37_Link.c = 'blue') AND
        (t_40_Link.a = t_42_Link.b) AND
        (t_40_Link.c = 'blue') AND
        (t_42_Link.c = 'blue') AND
        (t_42_Link.a = t_44_Link.b) AND
        (t_44_Link.c = 'blue')
     UNION ALL
    
      SELECT
        t_62_Link.a AS a,
        t_49_Link.b AS b,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_3_Link AS t_62_Link, t_3_Link AS t_60_Link, t_3_Link AS t_58_Link, t_3_Link AS t_55_Link, t_3_Link AS t_52_Link, t_3_Link AS t_49_Link
      WHERE
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 5000) AND
        (((((((0) + (1))) + (1))) + (1)) < 5000) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_49_Link.a = t_52_Link.b) AND
        (t_49_Link.c = 'blue') AND
        (t_52_Link.a = t_55_Link.b) AND
        (t_52_Link.c = 'blue') AND
        (t_55_Link.a = t_58_Link.b) AND
        (t_55_Link.c = 'blue') AND
        (t_58_Link.a = t_60_Link.b) AND
        (t_58_Link.c = 'blue') AND
        (t_60_Link.c = 'blue') AND
        (t_60_Link.a = t_62_Link.b) AND
        (t_62_Link.c = 'blue')
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_63_Reach_RecursiveCte_f1.a AS a,
  t_65_Link.b AS b,
  ((t_63_Reach_RecursiveCte_f1.synalog_step) + (1)) AS synalog_step
FROM
  t_1_Reach_RecursiveCte_f1 AS t_63_Reach_RecursiveCte_f1, t_3_Link AS t_65_Link
WHERE
  (t_63_Reach_RecursiveCte_f1.synalog_step < 5000) AND
  (t_65_Link.c = 'blue') AND
  (t_63_Reach_RecursiveCte_f1.b = t_65_Link.a)),
t_0_R AS (SELECT
  Reach_RecursiveCte_f1.a AS a,
  Reach_RecursiveCte_f1.b AS b
FROM
  t_1_Reach_RecursiveCte_f1 AS Reach_RecursiveCte_f1
GROUP BY Reach_RecursiveCte_f1.a, Reach_RecursiveCte_f1.b)
SELECT
  R.b AS b
FROM
  t_0_R AS R
WHERE
  (R.a = 1) ORDER BY b;