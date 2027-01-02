-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

SELECT
  CASE WHEN (2 = 2) THEN ((28) + (CASE WHEN (((MOD(CAST(2024 AS numeric), NULLIF(CAST(4 AS numeric), 0))) = 0) AND (((MOD(CAST(2024 AS numeric), NULLIF(CAST(100 AS numeric), 0))) != 0) OR ((MOD(CAST(2024 AS numeric), NULLIF(CAST(400 AS numeric), 0))) = 0))) THEN 1 ELSE 0 END)) WHEN ((((2 = 4) OR (2 = 6)) OR (2 = 9)) OR (2 = 11)) THEN 30 ELSE 31 END AS a,
  CASE WHEN (2 = 2) THEN ((28) + (CASE WHEN (((MOD(CAST(2023 AS numeric), NULLIF(CAST(4 AS numeric), 0))) = 0) AND (((MOD(CAST(2023 AS numeric), NULLIF(CAST(100 AS numeric), 0))) != 0) OR ((MOD(CAST(2023 AS numeric), NULLIF(CAST(400 AS numeric), 0))) = 0))) THEN 1 ELSE 0 END)) WHEN ((((2 = 4) OR (2 = 6)) OR (2 = 9)) OR (2 = 11)) THEN 30 ELSE 31 END AS b,
  CASE WHEN (2 = 2) THEN ((28) + (CASE WHEN (((MOD(CAST(2000 AS numeric), NULLIF(CAST(4 AS numeric), 0))) = 0) AND (((MOD(CAST(2000 AS numeric), NULLIF(CAST(100 AS numeric), 0))) != 0) OR ((MOD(CAST(2000 AS numeric), NULLIF(CAST(400 AS numeric), 0))) = 0))) THEN 1 ELSE 0 END)) WHEN ((((2 = 4) OR (2 = 6)) OR (2 = 9)) OR (2 = 11)) THEN 30 ELSE 31 END AS c,
  CASE WHEN (2 = 2) THEN ((28) + (CASE WHEN (((MOD(CAST(1900 AS numeric), NULLIF(CAST(4 AS numeric), 0))) = 0) AND (((MOD(CAST(1900 AS numeric), NULLIF(CAST(100 AS numeric), 0))) != 0) OR ((MOD(CAST(1900 AS numeric), NULLIF(CAST(400 AS numeric), 0))) = 0))) THEN 1 ELSE 0 END)) WHEN ((((2 = 4) OR (2 = 6)) OR (2 = 9)) OR (2 = 11)) THEN 30 ELSE 31 END AS d,
  CASE WHEN (4 = 2) THEN ((28) + (CASE WHEN (((MOD(CAST(2023 AS numeric), NULLIF(CAST(4 AS numeric), 0))) = 0) AND (((MOD(CAST(2023 AS numeric), NULLIF(CAST(100 AS numeric), 0))) != 0) OR ((MOD(CAST(2023 AS numeric), NULLIF(CAST(400 AS numeric), 0))) = 0))) THEN 1 ELSE 0 END)) WHEN ((((4 = 4) OR (4 = 6)) OR (4 = 9)) OR (4 = 11)) THEN 30 ELSE 31 END AS e,
  CASE WHEN (12 = 2) THEN ((28) + (CASE WHEN (((MOD(CAST(2023 AS numeric), NULLIF(CAST(4 AS numeric), 0))) = 0) AND (((MOD(CAST(2023 AS numeric), NULLIF(CAST(100 AS numeric), 0))) != 0) OR ((MOD(CAST(2023 AS numeric), NULLIF(CAST(400 AS numeric), 0))) = 0))) THEN 1 ELSE 0 END)) WHEN ((((12 = 4) OR (12 = 6)) OR (12 = 9)) OR (12 = 11)) THEN 30 ELSE 31 END AS f;