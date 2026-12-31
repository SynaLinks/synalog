-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_1_Follows AS (SELECT * FROM (
  
    SELECT
      'ann' AS a,
      'bob' AS b
   UNION ALL
  
    SELECT
      'bob' AS a,
      'ann' AS b
   UNION ALL
  
    SELECT
      'ann' AS a,
      'cat' AS b
   UNION ALL
  
    SELECT
      'cat' AS a,
      'dan' AS b
   UNION ALL
  
    SELECT
      'dan' AS a,
      'cat' AS b
   UNION ALL
  
    SELECT
      'bob' AS a,
      'cat' AS b
   UNION ALL
  
    SELECT
      'eve' AS a,
      'ann' AS b
   UNION ALL
  
    SELECT
      'eve' AS a,
      'bob' AS b
   UNION ALL
  
    SELECT
      'eve' AS a,
      'cat' AS b
   UNION ALL
  
    SELECT
      'dan' AS a,
      'eve' AS b
   UNION ALL
  
    SELECT
      'fay' AS a,
      'cat' AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_D_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      Follows.b AS u,
      1 AS followers,
      0 AS following
    FROM
      t_1_Follows AS Follows
   UNION ALL
  
    SELECT
      t_2_Follows.a AS u,
      0 AS followers,
      1 AS following
    FROM
      t_1_Follows AS t_2_Follows
  
) AS UNUSED_TABLE_NAME  )
SELECT
  D_MultBodyAggAux.u AS u,
  SUM(D_MultBodyAggAux.followers) AS followers,
  SUM(D_MultBodyAggAux.following) AS following
FROM
  t_0_D_MultBodyAggAux AS D_MultBodyAggAux
GROUP BY D_MultBodyAggAux.u ORDER BY u, followers, following;