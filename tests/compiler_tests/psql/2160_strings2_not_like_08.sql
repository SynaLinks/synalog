-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_1_W AS (SELECT * FROM (
  
    SELECT
      'a_c' AS w
   UNION ALL
  
    SELECT
      'abc' AS w
   UNION ALL
  
    SELECT
      '50%' AS w
   UNION ALL
  
    SELECT
      '500' AS w
   UNION ALL
  
    SELECT
      E'x\\y' AS w
   UNION ALL
  
    SELECT
      '' AS w
   UNION ALL
  
    SELECT
      'Ab' AS w
   UNION ALL
  
    SELECT
      'a%c' AS w
   UNION ALL
  
    SELECT
      'aXc' AS w
   UNION ALL
  
    SELECT
      'ac' AS w
   UNION ALL
  
    SELECT
      'hello world' AS w
   UNION ALL
  
    SELECT
      '_x' AS w
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_W.w AS w
FROM
  t_1_W AS t_0_W
WHERE
  ((t_0_W.w LIKE E'%\\\\%' ESCAPE '\') = false) ORDER BY w;