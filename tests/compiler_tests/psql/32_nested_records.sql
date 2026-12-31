-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord14212448856759781937' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord14212448856759781937 as ("email" text, "phone" text); end if; END $$;
DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord10418619936427836919' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord10418619936427836919 as ("contact" synalog_home.synalogrecord14212448856759781937, "name" text); end if; END $$;
WITH t_0_Person AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      ROW(ROW('alice@example.com', '123')::synalog_home.synalogrecord14212448856759781937, 'Alice')::synalog_home.synalogrecord10418619936427836919 AS info
   UNION ALL
  
    SELECT
      2 AS id,
      ROW(ROW('bob@example.com', '456')::synalog_home.synalogrecord14212448856759781937, 'Bob')::synalog_home.synalogrecord10418619936427836919 AS info
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Person.id AS id,
  (Person.info).name AS name,
  ((Person.info).contact).email AS email
FROM
  t_0_Person AS Person ORDER BY id;