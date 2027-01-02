-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_0_F AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      '12' AS s
   UNION ALL
  
    SELECT
      2 AS i,
      '1.255' AS s
   UNION ALL
  
    SELECT
      3 AS i,
      'abc' AS s
   UNION ALL
  
    SELECT
      4 AS i,
      CAST(null AS text) AS s
   UNION ALL
  
    SELECT
      5 AS i,
      '12345' AS s
   UNION ALL
  
    SELECT
      6 AS i,
      '9223372036854775807' AS s
   UNION ALL
  
    SELECT
      7 AS i,
      '9223372036854775808' AS s
  
) AS UNUSED_TABLE_NAME  )
SELECT
  F.i AS i,
  (SELECT CASE WHEN synalog_v ~ '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' THEN CASE WHEN ROUND(CAST(synalog_v AS numeric)) BETWEEN -9223372036854775808 AND 9223372036854775807 THEN CAST(ROUND(CAST(synalog_v AS numeric)) AS BIGINT) END END FROM (SELECT CAST(F.s AS text) AS synalog_v OFFSET 0) AS synalog_q) AS n,
  (SELECT CASE WHEN synalog_v ~ '^[[:space:]]*[+-]?([0-9]+([.][0-9]*)?|[.][0-9]+)([eE][+-]?[0-9]+)?[[:space:]]*$' THEN CASE WHEN ABS(ROUND(CAST(synalog_v AS numeric), 2)) < 1e3 THEN CAST(CAST(synalog_v AS numeric) AS DECIMAL(5,2)) END END FROM (SELECT CAST(F.s AS text) AS synalog_v OFFSET 0) AS synalog_q) AS x
FROM
  t_0_F AS F ORDER BY i;