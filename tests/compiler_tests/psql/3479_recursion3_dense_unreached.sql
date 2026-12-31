-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH RECURSIVE t_2_E AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      3 AS b,
      2 AS w
   UNION ALL
  
    SELECT
      1 AS a,
      4 AS b,
      5 AS w
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b,
      4 AS w
   UNION ALL
  
    SELECT
      2 AS a,
      5 AS b,
      5 AS w
   UNION ALL
  
    SELECT
      3 AS a,
      1 AS b,
      5 AS w
   UNION ALL
  
    SELECT
      3 AS a,
      2 AS b,
      3 AS w
   UNION ALL
  
    SELECT
      3 AS a,
      4 AS b,
      4 AS w
   UNION ALL
  
    SELECT
      3 AS a,
      5 AS b,
      2 AS w
   UNION ALL
  
    SELECT
      4 AS a,
      1 AS b,
      2 AS w
   UNION ALL
  
    SELECT
      4 AS a,
      3 AS b,
      3 AS w
   UNION ALL
  
    SELECT
      5 AS a,
      2 AS b,
      2 AS w
   UNION ALL
  
    SELECT
      5 AS a,
      3 AS b,
      5 AS w
  
) AS UNUSED_TABLE_NAME  ),
t_1_N_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      E.a AS x
    FROM
      t_2_E AS E
   UNION ALL
  
    SELECT
      t_3_E.b AS x
    FROM
      t_2_E AS t_3_E
  
) AS UNUSED_TABLE_NAME  ),
t_0_N AS (SELECT
  N_MultBodyAggAux.x AS x
FROM
  t_1_N_MultBodyAggAux AS N_MultBodyAggAux
GROUP BY N_MultBodyAggAux.x),
t_5_R_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        1 AS x,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        t_6_E.b AS x,
        ((0) + (1)) AS synalog_step
      FROM
        t_2_E AS t_6_E
      WHERE
        (0 < 5000) AND
        (1 = 0) AND
        (t_6_E.a = 1)
     UNION ALL
    
      SELECT
        t_9_E.b AS x,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        t_2_E AS t_11_E, t_2_E AS t_9_E
      WHERE
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_9_E.a = t_11_E.b) AND
        (t_11_E.a = 1)
     UNION ALL
    
      SELECT
        t_14_E.b AS x,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        t_2_E AS t_18_E, t_2_E AS t_16_E, t_2_E AS t_14_E
      WHERE
        (((((0) + (1))) + (1)) < 5000) AND
        (((0) + (1)) < 5000) AND
        (0 < 5000) AND
        (1 = 0) AND
        (t_14_E.a = t_16_E.b) AND
        (t_16_E.a = t_18_E.b) AND
        (t_18_E.a = 1)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  t_21_E.b AS x,
  ((t_20_R_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_5_R_RecursiveCte AS t_20_R_RecursiveCte, t_2_E AS t_21_E
WHERE
  (t_20_R_RecursiveCte.synalog_step < 5000) AND
  (t_21_E.a = t_20_R_RecursiveCte.x)),
t_4_R AS (SELECT
  R_RecursiveCte.x AS x
FROM
  t_5_R_RecursiveCte AS R_RecursiveCte
GROUP BY R_RecursiveCte.x)
SELECT
  N.x AS x
FROM
  t_0_N AS N
WHERE
  (CAST((SELECT
    MIN((CASE WHEN x_10 = 0 THEN 1 ELSE NULL END)) AS synalog_value
  FROM
    t_4_R AS R, UNNEST(ARRAY[0]) as x_10
  WHERE
    (R.x = N.x)) AS numeric) IS NULL) ORDER BY x;