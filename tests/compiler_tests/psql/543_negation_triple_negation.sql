-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_2_NotA AS (SELECT
  x_17 AS x
FROM
  UNNEST(ARRAY[1, 2]) as x_17
WHERE
  (CAST((SELECT
    MIN((CASE WHEN x_20 = 0 THEN 1 ELSE NULL END)) AS synalog_value
  FROM
    UNNEST(ARRAY[0]) as x_20
  WHERE
    (x_17 = 1)) AS numeric) IS NULL)),
t_0_NotNotA AS (SELECT
  x_10 AS x
FROM
  UNNEST(ARRAY[1, 2]) as x_10
WHERE
  (CAST((SELECT
    MIN((CASE WHEN x_13 = 0 THEN 1 ELSE NULL END)) AS synalog_value
  FROM
    t_2_NotA AS NotA, UNNEST(ARRAY[0]) as x_13
  WHERE
    (NotA.x = x_10)) AS numeric) IS NULL))
SELECT
  x_3 AS x
FROM
  UNNEST(ARRAY[1, 2]) as x_3
WHERE
  (CAST((SELECT
    MIN((CASE WHEN x_6 = 0 THEN 1 ELSE NULL END)) AS synalog_value
  FROM
    t_0_NotNotA AS NotNotA, UNNEST(ARRAY[0]) as x_6
  WHERE
    (NotNotA.x = x_3)) AS numeric) IS NULL);