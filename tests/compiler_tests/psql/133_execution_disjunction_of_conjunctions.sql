-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

SELECT * FROM (
  
    SELECT
      x_3 AS x
    FROM
      UNNEST(ARRAY[1, 2, 3, 4]) as x_3
    WHERE
      (x_3 > 0) AND
      (x_3 < 2)
   UNION ALL
  
    SELECT
      4 AS x
    FROM
      UNNEST(ARRAY[1, 2, 3, 4]) as x_3
    WHERE
      (x_3 = 4)
  
) AS UNUSED_TABLE_NAME  ORDER BY x ;