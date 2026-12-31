-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_0_Event AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      '2025-12-30 23:15:00' AS "at",
      'login' AS kind,
      'ana' AS "user"
   UNION ALL
  
    SELECT
      2 AS id,
      '2026-01-02 08:05:30' AS "at",
      'buy' AS kind,
      'ana' AS "user"
   UNION ALL
  
    SELECT
      3 AS id,
      '2026-01-15 12:00:00' AS "at",
      'login' AS kind,
      'ben' AS "user"
   UNION ALL
  
    SELECT
      4 AS id,
      '2026-02-01 00:00:01' AS "at",
      'buy' AS kind,
      'ben' AS "user"
   UNION ALL
  
    SELECT
      5 AS id,
      '2026-02-14 18:45:10' AS "at",
      'buy' AS kind,
      'ana' AS "user"
   UNION ALL
  
    SELECT
      6 AS id,
      '2026-02-28 23:59:59' AS "at",
      'login' AS kind,
      'cy' AS "user"
   UNION ALL
  
    SELECT
      7 AS id,
      '2026-03-01 06:30:00' AS "at",
      'buy' AS kind,
      'cy' AS "user"
   UNION ALL
  
    SELECT
      8 AS id,
      '2026-03-15 14:20:00' AS "at",
      'refund' AS kind,
      'ana' AS "user"
   UNION ALL
  
    SELECT
      9 AS id,
      '2026-03-31 09:00:00' AS "at",
      'login' AS kind,
      'ben' AS "user"
   UNION ALL
  
    SELECT
      10 AS id,
      '2026-04-01 10:10:10' AS "at",
      'buy' AS kind,
      'ben' AS "user"
  
) AS UNUSED_TABLE_NAME  ),
t_2_Price AS (SELECT * FROM (
  
    SELECT
      'ana' AS "user",
      '2026-01' AS month,
      10 AS amount
   UNION ALL
  
    SELECT
      'ana' AS "user",
      '2026-02' AS month,
      12 AS amount
   UNION ALL
  
    SELECT
      'ben' AS "user",
      '2026-01' AS month,
      7 AS amount
   UNION ALL
  
    SELECT
      'ben' AS "user",
      '2026-02' AS month,
      9 AS amount
   UNION ALL
  
    SELECT
      'ben' AS "user",
      '2026-04' AS month,
      8 AS amount
   UNION ALL
  
    SELECT
      'cy' AS "user",
      '2026-03' AS month,
      20 AS amount
  
) AS UNUSED_TABLE_NAME  ),
t_1_Priced AS (SELECT
  Price."user" AS "user",
  Price.month AS month
FROM
  t_2_Price AS Price
GROUP BY Price."user", Price.month)
SELECT
  Event.id AS id
FROM
  t_0_Event AS Event
WHERE
  (CAST((SELECT
    MIN((CASE WHEN x_8 = 0 THEN 1 ELSE NULL END)) AS synalog_value
  FROM
    t_1_Priced AS Priced, UNNEST(ARRAY[0]) as x_8
  WHERE
    (Priced."user" = Event."user") AND
    (Priced.month = SUBSTR(Event."at", 1, 7))) AS numeric) IS NULL) AND
  (Event.kind = 'buy');