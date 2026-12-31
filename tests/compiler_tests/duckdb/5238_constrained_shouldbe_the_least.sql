-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_13_Last AS (SELECT
  MAX(x_126.unnested_pod.model_id) AS id
FROM
  (select unnest(Clingo('', ['Item', 'Take', 'Light', 'Load'], [])) as unnested_pod) as x_126, (select unnest(x_126.unnested_pod.model) as unnested_pod) as x_129
WHERE
  (x_129.unnested_pod.predicate = 'Take')),
t_0_Best AS (SELECT
  (CASE WHEN 0 < 0 THEN NULL ELSE array_extract(x_32.unnested_pod.args, CAST(0 + 1 AS BIGINT)) END) AS name
FROM
  t_13_Last AS Last, (select unnest(Clingo('', ['Item', 'Take', 'Light', 'Load'], [])) as unnested_pod) as x_29, (select unnest(x_29.unnested_pod.model) as unnested_pod) as x_32
WHERE
  (Last.id = x_29.unnested_pod.model_id) AND
  (x_32.unnested_pod.predicate = 'Take')),
t_30_Item AS (SELECT * FROM (
  
    SELECT
      'a' AS name,
      3 AS weight
   UNION ALL
  
    SELECT
      'b' AS name,
      4 AS weight
   UNION ALL
  
    SELECT
      'c' AS name,
      6 AS weight
  
) AS UNUSED_TABLE_NAME  )
SELECT
  SUM(Item.weight) AS w
FROM
  t_0_Best AS Best, t_30_Item AS Item
WHERE
  (Item.name = Best.name);