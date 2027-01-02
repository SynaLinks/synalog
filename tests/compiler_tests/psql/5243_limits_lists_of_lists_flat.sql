-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      ARRAY[to_jsonb(ARRAY[1, 2]), to_jsonb(ARRAY[3])] AS l
   UNION ALL
  
    SELECT
      2 AS i,
      ARRAY[to_jsonb(ARRAY[3]), to_jsonb(ARRAY[1])] AS l
   UNION ALL
  
    SELECT
      3 AS i,
      ARRAY[to_jsonb(ARRAY[7])] AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.i AS i,
  x_5 AS x
FROM
  t_1_L AS t_0_L, LATERAL (SELECT (SELECT CASE WHEN synalog_j IS NULL THEN NULL ELSE ARRAY(SELECT CAST(synalog_e AS numeric) FROM jsonb_array_elements_text(synalog_j) AS synalog_e) END FROM (SELECT synalog_u AS synalog_j) AS synalog_n) AS x_4 FROM UNNEST(t_0_L.l) AS synalog_u) AS pushkin_x_4, UNNEST(x_4) as x_5 ORDER BY i, x;