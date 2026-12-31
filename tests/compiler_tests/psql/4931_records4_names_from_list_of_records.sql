-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord10283957592820413579' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord10283957592820413579 as ("city" text); end if; END $$;
DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord1627638053154733253' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord1627638053154733253 as ("n" text); end if; END $$;
DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord11105709651695840204' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord11105709651695840204 as ("age" numeric, "home" synalog_home.synalogrecord10283957592820413579, "name" text, "tags" text[]); end if; END $$;
WITH t_2_P AS (SELECT * FROM (
  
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
  
) AS UNUSED_TABLE_NAME  ),
t_1_L AS (SELECT
  ((P.r).home).city AS city,
  ARRAY_AGG(ROW((P.r).name)::synalog_home.synalogrecord1627638053154733253) AS l
FROM
  t_2_P AS P
WHERE
  (((P.r).home).city IS NOT null)
GROUP BY ((P.r).home).city)
SELECT
  t_0_L.city AS city,
  (x_3).n AS n
FROM
  t_1_L AS t_0_L, LATERAL (SELECT UNNEST(t_0_L.l) AS x_3) AS pushkin_x_3 ORDER BY city, n;