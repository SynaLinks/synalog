-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_1_W AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'apple' AS w
   UNION ALL
  
    SELECT
      2 AS id,
      'Apple' AS w
   UNION ALL
  
    SELECT
      3 AS id,
      'banana' AS w
   UNION ALL
  
    SELECT
      4 AS id,
      'Zebra' AS w
   UNION ALL
  
    SELECT
      5 AS id,
      'zebra' AS w
   UNION ALL
  
    SELECT
      6 AS id,
      'éclair' AS w
   UNION ALL
  
    SELECT
      7 AS id,
      'Eclair' AS w
   UNION ALL
  
    SELECT
      8 AS id,
      '10' AS w
   UNION ALL
  
    SELECT
      9 AS id,
      '9' AS w
   UNION ALL
  
    SELECT
      10 AS id,
      'a b' AS w
   UNION ALL
  
    SELECT
      11 AS id,
      'a-b' AS w
   UNION ALL
  
    SELECT
      12 AS id,
      'a_b' AS w
   UNION ALL
  
    SELECT
      13 AS id,
      '' AS w
   UNION ALL
  
    SELECT
      14 AS id,
      'ä' AS w
   UNION ALL
  
    SELECT
      15 AS id,
      'z' AS w
  
) AS UNUSED_TABLE_NAME  )
SELECT
  SUBSTR(t_0_W.w, 1, 1) AS c,
  SUM(1) AS n
FROM
  t_1_W AS t_0_W
WHERE
  (LENGTH(t_0_W.w) > 0)
GROUP BY SUBSTR(t_0_W.w, 1, 1) ORDER BY c, n;