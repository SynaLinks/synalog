-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord15014184063026700746' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord15014184063026700746 as ("arg" numeric, "value" numeric); end if; END $$;
WITH t_2_L AS (SELECT * FROM (
  
    SELECT
      1 AS k,
      ARRAY[1, 2, 3] AS l
   UNION ALL
  
    SELECT
      2 AS k,
      CAST('{}' AS numeric[]) AS l
   UNION ALL
  
    SELECT
      3 AS k,
      ARRAY[7] AS l
   UNION ALL
  
    SELECT
      4 AS k,
      ARRAY[5, 5, 9, 1] AS l
   UNION ALL
  
    SELECT
      5 AS k,
      CAST(null AS numeric[]) AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.k AS k,
  (SELECT
  (ARRAY_AGG((x_17).arg order by (x_17).value nulls last, (x_17).arg nulls last))[1] AS synalog_value
FROM
  UNNEST(t_0_L.l) as x_7, UNNEST(ARRAY[0]) as x_8, LATERAL (SELECT UNNEST(ARRAY[(CASE WHEN x_8 = 0 THEN ROW(x_7, ABS(((((x_7) * (x_7))) - (20))))::synalog_home.synalogrecord15014184063026700746 ELSE NULL END)]) AS x_17) AS pushkin_x_17) AS v
FROM
  t_2_L AS t_0_L ORDER BY k;