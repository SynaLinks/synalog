-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_6_Even_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      0 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_5_Even_fr1 AS (SELECT
  Even_MultBodyAggAux_f4.x AS x
FROM
  t_6_Even_MultBodyAggAux_f4 AS Even_MultBodyAggAux_f4
GROUP BY Even_MultBodyAggAux_f4.x),
t_4_Odd_fr2 AS (SELECT
  ((Even_fr1.x) + (1)) AS x
FROM
  t_5_Even_fr1 AS Even_fr1
GROUP BY ((Even_fr1.x) + (1))),
t_3_Even_MultBodyAggAux_f8 AS (SELECT * FROM (
  
    SELECT
      ((Odd_fr2.x) + (1)) AS x
    FROM
      t_4_Odd_fr2 AS Odd_fr2
   UNION ALL
  
    SELECT
      0 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_2_Even_fr3 AS (SELECT
  Even_MultBodyAggAux_f8.x AS x
FROM
  t_3_Even_MultBodyAggAux_f8 AS Even_MultBodyAggAux_f8
GROUP BY Even_MultBodyAggAux_f8.x),
t_1_Odd_fr4 AS (SELECT
  ((Even_fr3.x) + (1)) AS x
FROM
  t_2_Even_fr3 AS Even_fr3
GROUP BY ((Even_fr3.x) + (1))),
t_0_Even_MultBodyAggAux_f12 AS (SELECT * FROM (
  
    SELECT
      ((Odd_fr4.x) + (1)) AS x
    FROM
      t_1_Odd_fr4 AS Odd_fr4
   UNION ALL
  
    SELECT
      0 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Even_MultBodyAggAux_f12.x AS x
FROM
  t_0_Even_MultBodyAggAux_f12 AS Even_MultBodyAggAux_f12
GROUP BY Even_MultBodyAggAux_f12.x ORDER BY x;