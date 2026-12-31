-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_0_C AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'AB-001' AS code,
      'north' AS zone,
      CAST(12.5 AS double precision) AS x
   UNION ALL
  
    SELECT
      2 AS id,
      'AB-017' AS code,
      'south' AS zone,
      CAST(-3.75 AS double precision) AS x
   UNION ALL
  
    SELECT
      3 AS id,
      'XY-200' AS code,
      'north' AS zone,
      CAST(0.0 AS double precision) AS x
   UNION ALL
  
    SELECT
      4 AS id,
      'XY-031' AS code,
      'east' AS zone,
      CAST(7.0 AS double precision) AS x
   UNION ALL
  
    SELECT
      5 AS id,
      'QZ-999' AS code,
      'south' AS zone,
      CAST(-12.25 AS double precision) AS x
   UNION ALL
  
    SELECT
      6 AS id,
      'AB-120' AS code,
      'east' AS zone,
      CAST(99.9 AS double precision) AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  C.id AS id,
  CAST((CASE WHEN ((((C.id) * (7))) < 0) <> ((-4) < 0) THEN CEIL(CAST(((C.id) * (7)) AS double precision) / NULLIF(-4, 0)) ELSE FLOOR(CAST(((C.id) * (7)) AS double precision) / NULLIF(-4, 0)) END) AS BIGINT) AS q
FROM
  t_0_C AS C ORDER BY id, q;