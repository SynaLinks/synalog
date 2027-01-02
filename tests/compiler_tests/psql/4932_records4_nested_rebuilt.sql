-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord10283957592820413579' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord10283957592820413579 as ("city" text); end if; END $$;
DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord16192768143415371220' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord16192768143415371220 as ("b" numeric); end if; END $$;
DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord11105709651695840204' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord11105709651695840204 as ("age" numeric, "home" synalog_home.synalogrecord10283957592820413579, "name" text, "tags" text[]); end if; END $$;
WITH t_0_P AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      ROW(31, ROW('paris')::synalog_home.synalogrecord10283957592820413579, 'ann', ARRAY['a', 'b'])::synalog_home.synalogrecord11105709651695840204 AS r
   UNION ALL
  
    SELECT
      2 AS id,
      ROW(null, ROW('oslo')::synalog_home.synalogrecord10283957592820413579, 'bob', CAST('{}' AS text[]))::synalog_home.synalogrecord11105709651695840204 AS r
   UNION ALL
  
    SELECT
      3 AS id,
      ROW(45, ROW('paris')::synalog_home.synalogrecord10283957592820413579, 'cid', ARRAY['c'])::synalog_home.synalogrecord11105709651695840204 AS r
   UNION ALL
  
    SELECT
      4 AS id,
      ROW(22, ROW(null)::synalog_home.synalogrecord10283957592820413579, 'dee', ARRAY['a'])::synalog_home.synalogrecord11105709651695840204 AS r
   UNION ALL
  
    SELECT
      5 AS id,
      ROW(38, ROW('rome')::synalog_home.synalogrecord10283957592820413579, 'eve', ARRAY['b', 'c', 'd'])::synalog_home.synalogrecord11105709651695840204 AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  P.id AS id,
  (ROW((P.r).age)::synalog_home.synalogrecord16192768143415371220).b AS v
FROM
  t_0_P AS P ORDER BY id;