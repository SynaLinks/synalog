-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord9215874060465158745' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord9215874060465158745 as ("name" text, "tags" text[]); end if; END $$;
WITH t_1_R AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      ROW('a', ARRAY['x', 'y'])::synalog_home.synalogrecord9215874060465158745 AS r
   UNION ALL
  
    SELECT
      2 AS id,
      ROW('b', CAST('{}' AS text[]))::synalog_home.synalogrecord9215874060465158745 AS r
   UNION ALL
  
    SELECT
      3 AS id,
      ROW('c', ARRAY['y'])::synalog_home.synalogrecord9215874060465158745 AS r
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_R.id AS id
FROM
  t_1_R AS t_0_R, UNNEST((t_0_R.r).tags) as x_3
WHERE
  ('y' = x_3) ORDER BY id;