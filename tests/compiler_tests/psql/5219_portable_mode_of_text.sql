-- Compiled by SynaLog — logic programming for AI agents (https://github.com/synalinks/synalog).
-- Copyright 2025-2026 Yoan Sallami (Synalinks Team).
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_1_W AS (SELECT * FROM (
  
    SELECT
      'a' AS g,
      'pear' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      'fig' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      'pear' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      'fig' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      'kiwi' AS w
   UNION ALL
  
    SELECT
      'a' AS g,
      CAST(null AS text) AS w
   UNION ALL
  
    SELECT
      'b' AS g,
      'kiwi' AS w
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_W.g AS g,
  MODE() WITHIN GROUP (ORDER BY t_0_W.w) AS m
FROM
  t_1_W AS t_0_W
GROUP BY t_0_W.g;