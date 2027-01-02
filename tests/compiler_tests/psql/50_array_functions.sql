-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_1_Lists AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      ARRAY[1, 2] AS a,
      ARRAY[3, 4] AS b
   UNION ALL
  
    SELECT
      2 AS id,
      ARRAY[5] AS a,
      ARRAY[6, 7, 8] AS b
  
) AS UNUSED_TABLE_NAME  ),
t_0_Concatenated AS (SELECT
  Lists.id AS id,
  CARDINALITY((SELECT synalog_a || synalog_b FROM (SELECT Lists.a AS synalog_a, Lists.b AS synalog_b) AS synalog_n WHERE synalog_a IS NOT NULL AND synalog_b IS NOT NULL)) AS total_size,
  ((SELECT synalog_a || synalog_b FROM (SELECT Lists.a AS synalog_a, Lists.b AS synalog_b) AS synalog_n WHERE synalog_a IS NOT NULL AND synalog_b IS NOT NULL))[0 + 1] AS head
FROM
  t_1_Lists AS Lists)
SELECT
  Concatenated.id AS id,
  Concatenated.total_size AS total_size,
  Concatenated.head AS head
FROM
  t_0_Concatenated AS Concatenated ORDER BY id;