-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_3_T AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      0 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      1 AS x
   UNION ALL
  
    SELECT
      'b' AS g,
      3 AS x
  
) AS UNUSED_TABLE_NAME  ),
t_1_M AS (SELECT
  t_2_T.g AS g,
  MIN(t_2_T.x) AS m
FROM
  t_3_T AS t_2_T
GROUP BY t_2_T.g),
t_4_S AS (SELECT
  t_5_T.g AS g,
  SUM(t_5_T.x) AS t
FROM
  t_3_T AS t_5_T
GROUP BY t_5_T.g)
SELECT
  t_0_M.g AS g,
  (CAST(t_0_M.m AS double precision) / NULLIF(S.t, 0)) AS share
FROM
  t_1_M AS t_0_M, t_4_S AS S
WHERE
  (S.g = t_0_M.g) ORDER BY g;