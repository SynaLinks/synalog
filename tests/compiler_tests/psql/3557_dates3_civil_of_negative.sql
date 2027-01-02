-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

DO $$ BEGIN if not exists (select 1 from pg_type where typname = 'synalogrecord4918975907670343291' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord4918975907670343291 as ("d" numeric, "m" numeric, "y" numeric); end if; END $$;
SELECT
  (x_8).y AS y,
  (x_8).m AS m,
  (x_8).d AS d
FROM
  UNNEST(ARRAY[((((-1) + (719468))) - (((CAST(DIV(CAST(((((-1) + (719468))) - (CASE WHEN (((-1) + (719468)) >= 0) THEN 0 ELSE 146096 END)) AS numeric), NULLIF(146097, 0)) AS BIGINT)) * (146097))))]) as x_4, UNNEST(ARRAY[CAST(DIV(CAST(((((x_4) - (CAST(DIV(CAST(x_4 AS numeric), NULLIF(1460, 0)) AS BIGINT)))) + (((CAST(DIV(CAST(x_4 AS numeric), NULLIF(36524, 0)) AS BIGINT)) - (CAST(DIV(CAST(x_4 AS numeric), NULLIF(146096, 0)) AS BIGINT))))) AS numeric), NULLIF(365, 0)) AS BIGINT)]) as x_5, UNNEST(ARRAY[((x_4) - (((((365) * (x_5))) + (((CAST(DIV(CAST(x_5 AS numeric), NULLIF(4, 0)) AS BIGINT)) - (CAST(DIV(CAST(x_5 AS numeric), NULLIF(100, 0)) AS BIGINT)))))))]) as x_6, UNNEST(ARRAY[((CAST(DIV(CAST(((((5) * (x_6))) + (2)) AS numeric), NULLIF(153, 0)) AS BIGINT)) + (CASE WHEN (CAST(DIV(CAST(((((5) * (x_6))) + (2)) AS numeric), NULLIF(153, 0)) AS BIGINT) < 10) THEN 3 ELSE -9 END))]) as x_7, LATERAL (SELECT UNNEST(ARRAY[ROW(((((x_6) - (CAST(DIV(CAST(((((153) * (CAST(DIV(CAST(((((5) * (x_6))) + (2)) AS numeric), NULLIF(153, 0)) AS BIGINT)))) + (2)) AS numeric), NULLIF(5, 0)) AS BIGINT)))) + (1)), x_7, ((((x_5) + (((CAST(DIV(CAST(((((-1) + (719468))) - (CASE WHEN (((-1) + (719468)) >= 0) THEN 0 ELSE 146096 END)) AS numeric), NULLIF(146097, 0)) AS BIGINT)) * (400))))) + (CASE WHEN (x_7 <= 2) THEN 1 ELSE 0 END)))::synalog_home.synalogrecord4918975907670343291]) AS x_8) AS pushkin_x_8;