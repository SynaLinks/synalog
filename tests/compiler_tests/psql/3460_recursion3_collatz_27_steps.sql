-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing PostgreSQL environment.
set client_min_messages to warning;
DO $$ BEGIN if not exists (select 1 from pg_namespace where nspname = 'synalog_home') then create schema synalog_home; end if; END $$;
-- Empty synalog type: synalogrecord893574736;
DO $$ BEGIN if not exists (select 'I(am) :- I(think)' from pg_type where typname = 'synalogrecord893574736' and typnamespace = (select oid from pg_namespace where nspname = 'synalog_home')) then create type synalog_home.synalogrecord893574736 as (nirvana numeric); end if; END $$;

WITH RECURSIVE t_1_C_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        0 AS i,
        27 AS x,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        ((0) + (1)) AS i,
        CASE WHEN ((MOD(CAST(27 AS numeric), NULLIF(CAST(2 AS numeric), 0))) = 0) THEN CAST((CASE WHEN ((27) < 0) <> ((2) < 0) THEN CEIL(CAST(27 AS double precision) / NULLIF(2, 0)) ELSE FLOOR(CAST(27 AS double precision) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (27))) + (1)) END AS x,
        ((0) + (1)) AS synalog_step
      FROM
        (SELECT 'singleton' as s) as unused_singleton
      WHERE
        (27 != 1) AND
        (0 < 120) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((0) + (1))) + (1)) AS i,
        CASE WHEN ((MOD(CAST(x_44 AS numeric), NULLIF(CAST(2 AS numeric), 0))) = 0) THEN CAST((CASE WHEN ((x_44) < 0) <> ((2) < 0) THEN CEIL(CAST(x_44 AS double precision) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_44 AS double precision) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_44))) + (1)) END AS x,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        UNNEST(ARRAY[CASE WHEN ((MOD(CAST(27 AS numeric), NULLIF(CAST(2 AS numeric), 0))) = 0) THEN CAST((CASE WHEN ((27) < 0) <> ((2) < 0) THEN CEIL(CAST(27 AS double precision) / NULLIF(2, 0)) ELSE FLOOR(CAST(27 AS double precision) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (27))) + (1)) END]) as x_44
      WHERE
        (x_44 != 1) AND
        (((0) + (1)) < 120) AND
        (27 != 1) AND
        (0 < 120) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((0) + (1))) + (1))) + (1)) AS i,
        CASE WHEN ((MOD(CAST(x_67 AS numeric), NULLIF(CAST(2 AS numeric), 0))) = 0) THEN CAST((CASE WHEN ((x_67) < 0) <> ((2) < 0) THEN CEIL(CAST(x_67 AS double precision) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_67 AS double precision) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_67))) + (1)) END AS x,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        UNNEST(ARRAY[CASE WHEN ((MOD(CAST(27 AS numeric), NULLIF(CAST(2 AS numeric), 0))) = 0) THEN CAST((CASE WHEN ((27) < 0) <> ((2) < 0) THEN CEIL(CAST(27 AS double precision) / NULLIF(2, 0)) ELSE FLOOR(CAST(27 AS double precision) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (27))) + (1)) END]) as x_66, UNNEST(ARRAY[CASE WHEN ((MOD(CAST(x_66 AS numeric), NULLIF(CAST(2 AS numeric), 0))) = 0) THEN CAST((CASE WHEN ((x_66) < 0) <> ((2) < 0) THEN CEIL(CAST(x_66 AS double precision) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_66 AS double precision) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_66))) + (1)) END]) as x_67
      WHERE
        (x_67 != 1) AND
        (((((0) + (1))) + (1)) < 120) AND
        (x_66 != 1) AND
        (((0) + (1)) < 120) AND
        (27 != 1) AND
        (0 < 120) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS i,
        CASE WHEN ((MOD(CAST(x_94 AS numeric), NULLIF(CAST(2 AS numeric), 0))) = 0) THEN CAST((CASE WHEN ((x_94) < 0) <> ((2) < 0) THEN CEIL(CAST(x_94 AS double precision) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_94 AS double precision) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_94))) + (1)) END AS x,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        UNNEST(ARRAY[CASE WHEN ((MOD(CAST(27 AS numeric), NULLIF(CAST(2 AS numeric), 0))) = 0) THEN CAST((CASE WHEN ((27) < 0) <> ((2) < 0) THEN CEIL(CAST(27 AS double precision) / NULLIF(2, 0)) ELSE FLOOR(CAST(27 AS double precision) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (27))) + (1)) END]) as x_92, UNNEST(ARRAY[CASE WHEN ((MOD(CAST(x_92 AS numeric), NULLIF(CAST(2 AS numeric), 0))) = 0) THEN CAST((CASE WHEN ((x_92) < 0) <> ((2) < 0) THEN CEIL(CAST(x_92 AS double precision) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_92 AS double precision) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_92))) + (1)) END]) as x_93, UNNEST(ARRAY[CASE WHEN ((MOD(CAST(x_93 AS numeric), NULLIF(CAST(2 AS numeric), 0))) = 0) THEN CAST((CASE WHEN ((x_93) < 0) <> ((2) < 0) THEN CEIL(CAST(x_93 AS double precision) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_93 AS double precision) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_93))) + (1)) END]) as x_94
      WHERE
        (x_94 != 1) AND
        (((((((0) + (1))) + (1))) + (1)) < 120) AND
        (x_93 != 1) AND
        (((((0) + (1))) + (1)) < 120) AND
        (x_92 != 1) AND
        (((0) + (1)) < 120) AND
        (27 != 1) AND
        (0 < 120) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS i,
        CASE WHEN ((MOD(CAST(x_125 AS numeric), NULLIF(CAST(2 AS numeric), 0))) = 0) THEN CAST((CASE WHEN ((x_125) < 0) <> ((2) < 0) THEN CEIL(CAST(x_125 AS double precision) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_125 AS double precision) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_125))) + (1)) END AS x,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        UNNEST(ARRAY[CASE WHEN ((MOD(CAST(27 AS numeric), NULLIF(CAST(2 AS numeric), 0))) = 0) THEN CAST((CASE WHEN ((27) < 0) <> ((2) < 0) THEN CEIL(CAST(27 AS double precision) / NULLIF(2, 0)) ELSE FLOOR(CAST(27 AS double precision) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (27))) + (1)) END]) as x_122, UNNEST(ARRAY[CASE WHEN ((MOD(CAST(x_122 AS numeric), NULLIF(CAST(2 AS numeric), 0))) = 0) THEN CAST((CASE WHEN ((x_122) < 0) <> ((2) < 0) THEN CEIL(CAST(x_122 AS double precision) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_122 AS double precision) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_122))) + (1)) END]) as x_123, UNNEST(ARRAY[CASE WHEN ((MOD(CAST(x_123 AS numeric), NULLIF(CAST(2 AS numeric), 0))) = 0) THEN CAST((CASE WHEN ((x_123) < 0) <> ((2) < 0) THEN CEIL(CAST(x_123 AS double precision) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_123 AS double precision) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_123))) + (1)) END]) as x_124, UNNEST(ARRAY[CASE WHEN ((MOD(CAST(x_124 AS numeric), NULLIF(CAST(2 AS numeric), 0))) = 0) THEN CAST((CASE WHEN ((x_124) < 0) <> ((2) < 0) THEN CEIL(CAST(x_124 AS double precision) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_124 AS double precision) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_124))) + (1)) END]) as x_125
      WHERE
        (x_125 != 1) AND
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 120) AND
        (x_124 != 1) AND
        (((((((0) + (1))) + (1))) + (1)) < 120) AND
        (x_123 != 1) AND
        (((((0) + (1))) + (1)) < 120) AND
        (x_122 != 1) AND
        (((0) + (1)) < 120) AND
        (27 != 1) AND
        (0 < 120) AND
        (1 = 0)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  ((t_21_C_RecursiveCte.i) + (1)) AS i,
  CASE WHEN ((MOD(CAST(t_21_C_RecursiveCte.x AS numeric), NULLIF(CAST(2 AS numeric), 0))) = 0) THEN CAST((CASE WHEN ((t_21_C_RecursiveCte.x) < 0) <> ((2) < 0) THEN CEIL(CAST(t_21_C_RecursiveCte.x AS double precision) / NULLIF(2, 0)) ELSE FLOOR(CAST(t_21_C_RecursiveCte.x AS double precision) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (t_21_C_RecursiveCte.x))) + (1)) END AS x,
  ((t_21_C_RecursiveCte.synalog_step) + (1)) AS synalog_step
FROM
  t_1_C_RecursiveCte AS t_21_C_RecursiveCte
WHERE
  (t_21_C_RecursiveCte.x != 1) AND
  (t_21_C_RecursiveCte.synalog_step < 120)),
t_0_C AS (SELECT
  C_RecursiveCte.i AS i,
  C_RecursiveCte.x AS x
FROM
  t_1_C_RecursiveCte AS C_RecursiveCte
GROUP BY C_RecursiveCte.i, C_RecursiveCte.x)
SELECT
  MAX(C.i) AS n
FROM
  t_0_C AS C;