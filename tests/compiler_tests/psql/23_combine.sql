-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_1_Items AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      ARRAY['a', 'b'] AS tags
   UNION ALL
  
    SELECT
      2 AS id,
      ARRAY['c'] AS tags
   UNION ALL
  
    SELECT
      3 AS id,
      ARRAY['a', 'd', 'e'] AS tags
  
) AS UNUSED_TABLE_NAME  ),
t_0_AllTags AS (SELECT
  synalog_home.ARRAY_CONCAT_AGG(Items.tags) AS synalog_value
FROM
  t_1_Items AS Items),
t_2_FilteredTags AS (SELECT
  synalog_home.ARRAY_CONCAT_AGG(CASE WHEN (CARDINALITY(t_3_Items.tags) > 1) THEN t_3_Items.tags ELSE CAST('{}' AS text[]) END) AS synalog_value
FROM
  t_1_Items AS t_3_Items)
SELECT
  AllTags.synalog_value AS all_tags,
  FilteredTags.synalog_value AS filtered
FROM
  t_0_AllTags AS AllTags, t_2_FilteredTags AS FilteredTags;