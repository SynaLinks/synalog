-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH RECURSIVE t_1_C_RecursiveCte AS (SELECT * FROM (
  SELECT * FROM (
    
      SELECT
        0 AS i,
        27 AS x,
        0 AS synalog_step
     UNION ALL
    
      SELECT
        ((0) + (1)) AS i,
        CASE WHEN (((27) % NULLIF(2, 0)) = 0) THEN CAST((CASE WHEN ((27) < 0) <> ((2) < 0) THEN CEIL(CAST(27 AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(27 AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (27))) + (1)) END AS x,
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
        CASE WHEN (((x_44.unnested_pod) % NULLIF(2, 0)) = 0) THEN CAST((CASE WHEN ((x_44.unnested_pod) < 0) <> ((2) < 0) THEN CEIL(CAST(x_44.unnested_pod AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_44.unnested_pod AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_44.unnested_pod))) + (1)) END AS x,
        ((((0) + (1))) + (1)) AS synalog_step
      FROM
        (select unnest([CASE WHEN (((27) % NULLIF(2, 0)) = 0) THEN CAST((CASE WHEN ((27) < 0) <> ((2) < 0) THEN CEIL(CAST(27 AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(27 AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (27))) + (1)) END]) as unnested_pod) as x_44
      WHERE
        (x_44.unnested_pod != 1) AND
        (((0) + (1)) < 120) AND
        (27 != 1) AND
        (0 < 120) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((0) + (1))) + (1))) + (1)) AS i,
        CASE WHEN (((x_67.unnested_pod) % NULLIF(2, 0)) = 0) THEN CAST((CASE WHEN ((x_67.unnested_pod) < 0) <> ((2) < 0) THEN CEIL(CAST(x_67.unnested_pod AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_67.unnested_pod AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_67.unnested_pod))) + (1)) END AS x,
        ((((((0) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (select unnest([CASE WHEN (((27) % NULLIF(2, 0)) = 0) THEN CAST((CASE WHEN ((27) < 0) <> ((2) < 0) THEN CEIL(CAST(27 AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(27 AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (27))) + (1)) END]) as unnested_pod) as x_66, (select unnest([CASE WHEN (((x_66.unnested_pod) % NULLIF(2, 0)) = 0) THEN CAST((CASE WHEN ((x_66.unnested_pod) < 0) <> ((2) < 0) THEN CEIL(CAST(x_66.unnested_pod AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_66.unnested_pod AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_66.unnested_pod))) + (1)) END]) as unnested_pod) as x_67
      WHERE
        (x_67.unnested_pod != 1) AND
        (((((0) + (1))) + (1)) < 120) AND
        (x_66.unnested_pod != 1) AND
        (((0) + (1)) < 120) AND
        (27 != 1) AND
        (0 < 120) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS i,
        CASE WHEN (((x_94.unnested_pod) % NULLIF(2, 0)) = 0) THEN CAST((CASE WHEN ((x_94.unnested_pod) < 0) <> ((2) < 0) THEN CEIL(CAST(x_94.unnested_pod AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_94.unnested_pod AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_94.unnested_pod))) + (1)) END AS x,
        ((((((((0) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (select unnest([CASE WHEN (((27) % NULLIF(2, 0)) = 0) THEN CAST((CASE WHEN ((27) < 0) <> ((2) < 0) THEN CEIL(CAST(27 AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(27 AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (27))) + (1)) END]) as unnested_pod) as x_92, (select unnest([CASE WHEN (((x_92.unnested_pod) % NULLIF(2, 0)) = 0) THEN CAST((CASE WHEN ((x_92.unnested_pod) < 0) <> ((2) < 0) THEN CEIL(CAST(x_92.unnested_pod AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_92.unnested_pod AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_92.unnested_pod))) + (1)) END]) as unnested_pod) as x_93, (select unnest([CASE WHEN (((x_93.unnested_pod) % NULLIF(2, 0)) = 0) THEN CAST((CASE WHEN ((x_93.unnested_pod) < 0) <> ((2) < 0) THEN CEIL(CAST(x_93.unnested_pod AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_93.unnested_pod AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_93.unnested_pod))) + (1)) END]) as unnested_pod) as x_94
      WHERE
        (x_94.unnested_pod != 1) AND
        (((((((0) + (1))) + (1))) + (1)) < 120) AND
        (x_93.unnested_pod != 1) AND
        (((((0) + (1))) + (1)) < 120) AND
        (x_92.unnested_pod != 1) AND
        (((0) + (1)) < 120) AND
        (27 != 1) AND
        (0 < 120) AND
        (1 = 0)
     UNION ALL
    
      SELECT
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS i,
        CASE WHEN (((x_125.unnested_pod) % NULLIF(2, 0)) = 0) THEN CAST((CASE WHEN ((x_125.unnested_pod) < 0) <> ((2) < 0) THEN CEIL(CAST(x_125.unnested_pod AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_125.unnested_pod AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_125.unnested_pod))) + (1)) END AS x,
        ((((((((((0) + (1))) + (1))) + (1))) + (1))) + (1)) AS synalog_step
      FROM
        (select unnest([CASE WHEN (((27) % NULLIF(2, 0)) = 0) THEN CAST((CASE WHEN ((27) < 0) <> ((2) < 0) THEN CEIL(CAST(27 AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(27 AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (27))) + (1)) END]) as unnested_pod) as x_122, (select unnest([CASE WHEN (((x_122.unnested_pod) % NULLIF(2, 0)) = 0) THEN CAST((CASE WHEN ((x_122.unnested_pod) < 0) <> ((2) < 0) THEN CEIL(CAST(x_122.unnested_pod AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_122.unnested_pod AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_122.unnested_pod))) + (1)) END]) as unnested_pod) as x_123, (select unnest([CASE WHEN (((x_123.unnested_pod) % NULLIF(2, 0)) = 0) THEN CAST((CASE WHEN ((x_123.unnested_pod) < 0) <> ((2) < 0) THEN CEIL(CAST(x_123.unnested_pod AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_123.unnested_pod AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_123.unnested_pod))) + (1)) END]) as unnested_pod) as x_124, (select unnest([CASE WHEN (((x_124.unnested_pod) % NULLIF(2, 0)) = 0) THEN CAST((CASE WHEN ((x_124.unnested_pod) < 0) <> ((2) < 0) THEN CEIL(CAST(x_124.unnested_pod AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(x_124.unnested_pod AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (x_124.unnested_pod))) + (1)) END]) as unnested_pod) as x_125
      WHERE
        (x_125.unnested_pod != 1) AND
        (((((((((0) + (1))) + (1))) + (1))) + (1)) < 120) AND
        (x_124.unnested_pod != 1) AND
        (((((((0) + (1))) + (1))) + (1)) < 120) AND
        (x_123.unnested_pod != 1) AND
        (((((0) + (1))) + (1)) < 120) AND
        (x_122.unnested_pod != 1) AND
        (((0) + (1)) < 120) AND
        (27 != 1) AND
        (0 < 120) AND
        (1 = 0)
    
  ) AS UNUSED_TABLE_NAME  
) AS UNUSED_TABLE_NAME
UNION
SELECT
  ((t_21_C_RecursiveCte.i) + (1)) AS i,
  CASE WHEN (((t_21_C_RecursiveCte.x) % NULLIF(2, 0)) = 0) THEN CAST((CASE WHEN ((t_21_C_RecursiveCte.x) < 0) <> ((2) < 0) THEN CEIL(CAST(t_21_C_RecursiveCte.x AS DOUBLE) / NULLIF(2, 0)) ELSE FLOOR(CAST(t_21_C_RecursiveCte.x AS DOUBLE) / NULLIF(2, 0)) END) AS BIGINT) ELSE ((((3) * (t_21_C_RecursiveCte.x))) + (1)) END AS x,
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