-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_0_Gv AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      CAST(null AS numeric) AS b
   UNION ALL
  
    SELECT
      2 AS a,
      5 AS b
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Gv.a AS a,
  (CASE WHEN Gv.a IS NULL OR Gv.b IS NULL THEN NULL ELSE GREATEST(Gv.a, Gv.b) END) AS g,
  (CASE WHEN Gv.a IS NULL OR Gv.b IS NULL THEN NULL ELSE LEAST(Gv.a, Gv.b) END) AS l,
  (CASE WHEN Gv.a IS NULL OR CAST(2.5 AS double precision) IS NULL OR COALESCE(Gv.b, 0) IS NULL THEN NULL ELSE GREATEST(Gv.a, CAST(2.5 AS double precision), COALESCE(Gv.b, 0)) END) AS h
FROM
  t_0_Gv AS Gv ORDER BY a;