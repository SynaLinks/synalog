-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord5254081060469241495' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord5254081060469241495 as ("name" text, "score" numeric, "tags" text[]); end if; END $$;
WITH t_0_P AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      ROW('a', CAST(1.5 AS double precision), ARRAY['x'])::synalog_home.synalogrecord5254081060469241495 AS r
   UNION ALL
  
    SELECT
      2 AS id,
      ROW('b', null, CAST('{}' AS text[]))::synalog_home.synalogrecord5254081060469241495 AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P.id AS id,
  (P.r).name AS name,
  CARDINALITY((P.r).tags) AS n,
  (P.r).score AS s
FROM
  t_0_P AS P ORDER BY id;