-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH t_1_S AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      'north' AS r,
      'ax' AS p,
      3 AS q,
      CAST(10.0 AS double precision) AS pr
   UNION ALL
  
    SELECT
      2 AS id,
      'north' AS r,
      'ax' AS p,
      CAST(null AS numeric) AS q,
      CAST(10.0 AS double precision) AS pr
   UNION ALL
  
    SELECT
      3 AS id,
      'north' AS r,
      'bo' AS p,
      5 AS q,
      CAST(4.0 AS double precision) AS pr
   UNION ALL
  
    SELECT
      4 AS id,
      'south' AS r,
      'ax' AS p,
      1 AS q,
      CAST(12.0 AS double precision) AS pr
   UNION ALL
  
    SELECT
      5 AS id,
      'south' AS r,
      'cy' AS p,
      7 AS q,
      CAST(null AS numeric) AS pr
   UNION ALL
  
    SELECT
      6 AS id,
      'south' AS r,
      'cy' AS p,
      2 AS q,
      CAST(3.0 AS double precision) AS pr
   UNION ALL
  
    SELECT
      7 AS id,
      'east' AS r,
      'bo' AS p,
      CAST(null AS numeric) AS q,
      CAST(null AS numeric) AS pr
   UNION ALL
  
    SELECT
      8 AS id,
      CAST(null AS text) AS r,
      'ax' AS p,
      4 AS q,
      CAST(9.0 AS double precision) AS pr
   UNION ALL
  
    SELECT
      9 AS id,
      CAST(null AS text) AS r,
      'dz' AS p,
      6 AS q,
      CAST(1.0 AS double precision) AS pr
   UNION ALL
  
    SELECT
      10 AS id,
      'east' AS r,
      'dz' AS p,
      8 AS q,
      CAST(2.0 AS double precision) AS pr
   UNION ALL
  
    SELECT
      11 AS id,
      'north' AS r,
      'cy' AS p,
      3 AS q,
      CAST(6.0 AS double precision) AS pr
   UNION ALL
  
    SELECT
      12 AS id,
      'west' AS r,
      'ax' AS p,
      9 AS q,
      CAST(10.0 AS double precision) AS pr
  
) AS UNUSED_TABLE_NAME  ),
t_0_Hi AS (SELECT
  S.p AS k,
  MAX(S.pr) AS v
FROM
  t_1_S AS S
GROUP BY S.p),
t_2_Lo AS (SELECT
  t_3_S.p AS k,
  MIN(t_3_S.pr) AS v
FROM
  t_1_S AS t_3_S
GROUP BY t_3_S.p)
SELECT
  Hi.k AS k,
  ((Hi.v) - (Lo.v)) AS v
FROM
  t_0_Hi AS Hi, t_2_Lo AS Lo
WHERE
  (Lo.k = Hi.k) ORDER BY k;