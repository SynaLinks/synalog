-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH RECURSIVE t_5_Link AS (SELECT * FROM (
  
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
t_3_Reach_RecursiveCte_f1 AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        Link.a AS a,
        Link.b AS b,
        0 AS synalog_step
      FROM
        t_5_Link AS Link
     UNION ALL
    
      SELECT
        t_10_Link.a AS a,
        t_8_Link.b AS b,
        ((0) + (1)) AS synalog_step
      FROM
        t_5_Link AS t_10_Link, t_5_Link AS t_8_Link
      WHERE
        (0 < 5000) AND
        (1 = 0) AND
        (t_8_Link.a = t_10_Link.b)
     UNION ALL
    
      SELECT
        t_19_Link.a AS a,
        t_15_Link.b AS b,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        t_5_Link AS t_19_Link, t_5_Link AS t_17_Link, t_5_Link AS t_15_Link
      WHERE
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_15_Link.a = t_17_Link.b) AND
        (t_17_Link.a = t_19_Link.b)
     UNION ALL
    
      SELECT
        t_31_Link.a AS a,
        t_24_Link.b AS b,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_5_Link AS t_31_Link, t_5_Link AS t_29_Link, t_5_Link AS t_27_Link, t_5_Link AS t_24_Link
      WHERE
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_24_Link.a = t_27_Link.b) AND
        (t_27_Link.a = t_29_Link.b) AND
        (t_29_Link.a = t_31_Link.b)
     UNION ALL
    
      SELECT
        t_46_Link.a AS a,
        t_36_Link.b AS b,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_5_Link AS t_46_Link, t_5_Link AS t_44_Link, t_5_Link AS t_42_Link, t_5_Link AS t_39_Link, t_5_Link AS t_36_Link
      WHERE
        (((((((0) + (1))) + (1))) + (1)) < 5000) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_36_Link.a = t_39_Link.b) AND
        (t_39_Link.a = t_42_Link.b) AND
        (t_42_Link.a = t_44_Link.b) AND
        (t_44_Link.a = t_46_Link.b)
     UNION ALL
    
      SELECT
        t_64_Link.a AS a,
        t_51_Link.b AS b,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_5_Link AS t_64_Link, t_5_Link AS t_62_Link, t_5_Link AS t_60_Link, t_5_Link AS t_57_Link, t_5_Link AS t_54_Link, t_5_Link AS t_51_Link
      WHERE
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 5000) AND
        (((((((0) + (1))) + (1))) + (1)) < 5000) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_51_Link.a = t_54_Link.b) AND
        (t_54_Link.a = t_57_Link.b) AND
        (t_57_Link.a = t_60_Link.b) AND
        (t_60_Link.a = t_62_Link.b) AND
        (t_62_Link.a = t_64_Link.b)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_65_Reach_RecursiveCte_f1.a AS a,
  t_67_Link.b AS b,
  ((t_65_Reach_RecursiveCte_f1.synalog_step) + (1)) AS synalog_step
FROM
  t_3_Reach_RecursiveCte_f1 AS t_65_Reach_RecursiveCte_f1, t_5_Link AS t_67_Link
WHERE
  (t_65_Reach_RecursiveCte_f1.synalog_step < 5000) AND
  (t_65_Reach_RecursiveCte_f1.b = t_67_Link.a)),
t_2_R1 AS (SELECT
  Reach_RecursiveCte_f1.a AS a,
  Reach_RecursiveCte_f1.b AS b
FROM
  t_3_Reach_RecursiveCte_f1 AS Reach_RecursiveCte_f1
GROUP BY Reach_RecursiveCte_f1.a, Reach_RecursiveCte_f1.b),
t_1_Reach_RecursiveCte_f2 AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        R1.a AS a,
        R1.b AS b,
        0 AS synalog_step
      FROM
        t_2_R1 AS R1
     UNION ALL
    
      SELECT
        t_70_R1.a AS a,
        t_68_R1.b AS b,
        ((0) + (1)) AS synalog_step
      FROM
        t_2_R1 AS t_70_R1, t_2_R1 AS t_68_R1
      WHERE
        (0 < 5000) AND
        (1 = 0) AND
        (t_68_R1.a = t_70_R1.b)
     UNION ALL
    
      SELECT
        t_77_R1.a AS a,
        t_73_R1.b AS b,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        t_2_R1 AS t_77_R1, t_2_R1 AS t_75_R1, t_2_R1 AS t_73_R1
      WHERE
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_73_R1.a = t_75_R1.b) AND
        (t_75_R1.a = t_77_R1.b)
     UNION ALL
    
      SELECT
        t_85_R1.a AS a,
        t_79_R1.b AS b,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_2_R1 AS t_85_R1, t_2_R1 AS t_83_R1, t_2_R1 AS t_81_R1, t_2_R1 AS t_79_R1
      WHERE
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_79_R1.a = t_81_R1.b) AND
        (t_81_R1.a = t_83_R1.b) AND
        (t_83_R1.a = t_85_R1.b)
     UNION ALL
    
      SELECT
        t_95_R1.a AS a,
        t_87_R1.b AS b,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_2_R1 AS t_95_R1, t_2_R1 AS t_93_R1, t_2_R1 AS t_91_R1, t_2_R1 AS t_89_R1, t_2_R1 AS t_87_R1
      WHERE
        (((((((0) + (1))) + (1))) + (1)) < 5000) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_87_R1.a = t_89_R1.b) AND
        (t_89_R1.a = t_91_R1.b) AND
        (t_91_R1.a = t_93_R1.b) AND
        (t_93_R1.a = t_95_R1.b)
     UNION ALL
    
      SELECT
        t_107_R1.a AS a,
        t_97_R1.b AS b,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_2_R1 AS t_107_R1, t_2_R1 AS t_105_R1, t_2_R1 AS t_103_R1, t_2_R1 AS t_101_R1, t_2_R1 AS t_99_R1, t_2_R1 AS t_97_R1
      WHERE
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 5000) AND
        (((((((0) + (1))) + (1))) + (1)) < 5000) AND
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_97_R1.a = t_99_R1.b) AND
        (t_99_R1.a = t_101_R1.b) AND
        (t_101_R1.a = t_103_R1.b) AND
        (t_103_R1.a = t_105_R1.b) AND
        (t_105_R1.a = t_107_R1.b)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_108_Reach_RecursiveCte_f2.a AS a,
  t_109_R1.b AS b,
  ((t_108_Reach_RecursiveCte_f2.synalog_step) + (1)) AS synalog_step
FROM
  t_1_Reach_RecursiveCte_f2 AS t_108_Reach_RecursiveCte_f2, t_2_R1 AS t_109_R1
WHERE
  (t_108_Reach_RecursiveCte_f2.synalog_step < 5000) AND
  (t_109_R1.a = t_108_Reach_RecursiveCte_f2.b)),
t_0_R2 AS (SELECT
  Reach_RecursiveCte_f2.a AS a,
  Reach_RecursiveCte_f2.b AS b
FROM
  t_1_Reach_RecursiveCte_f2 AS Reach_RecursiveCte_f2
GROUP BY Reach_RecursiveCte_f2.a, Reach_RecursiveCte_f2.b)
SELECT
  SUM(1) AS n
FROM
  t_0_R2 AS R2;