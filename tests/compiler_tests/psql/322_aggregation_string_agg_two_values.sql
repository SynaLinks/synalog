-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_2_V AS (SELECT * FROM (
  
    SELECT
      'a' AS s
   UNION ALL
  
    SELECT
      'b' AS s
  
) AS UNUSED_TABLE_NAME  ),
t_1_J AS (SELECT
  STRING_AGG(CAST(V.s AS TEXT), ',') AS j
FROM
  t_2_V AS V)
SELECT
  CARDINALITY((CASE WHEN t_0_J.j = '' THEN ARRAY[''] ELSE STRING_TO_ARRAY(t_0_J.j, ',') END)) AS parts,
  LENGTH(t_0_J.j) AS length
FROM
  t_1_J AS t_0_J;