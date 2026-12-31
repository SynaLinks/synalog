-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

SELECT
  x_8.unnested_pod.y AS y,
  x_8.unnested_pod.m AS m,
  x_8.unnested_pod.d AS d
FROM
  (select unnest([((((-1) + (719468))) - ((((((((-1) + (719468))) - (CASE WHEN (((-1) + (719468)) >= 0) THEN 0 ELSE 146096 END))) // NULLIF(146097, 0)) * (146097))))]) as unnested_pod) as x_4, (select unnest([(((((x_4.unnested_pod) - ((x_4.unnested_pod) // NULLIF(1460, 0)))) + ((((x_4.unnested_pod) // NULLIF(36524, 0)) - ((x_4.unnested_pod) // NULLIF(146096, 0)))))) // NULLIF(365, 0)]) as unnested_pod) as x_5, (select unnest([((x_4.unnested_pod) - (((((365) * (x_5.unnested_pod))) + ((((x_5.unnested_pod) // NULLIF(4, 0)) - ((x_5.unnested_pod) // NULLIF(100, 0)))))))]) as unnested_pod) as x_6, (select unnest([(((((((5) * (x_6.unnested_pod))) + (2))) // NULLIF(153, 0)) + (CASE WHEN ((((((5) * (x_6.unnested_pod))) + (2))) // NULLIF(153, 0) < 10) THEN 3 ELSE -9 END))]) as unnested_pod) as x_7, (select unnest([{d: ((((x_6.unnested_pod) - ((((((153) * ((((((5) * (x_6.unnested_pod))) + (2))) // NULLIF(153, 0)))) + (2))) // NULLIF(5, 0)))) + (1)), m: x_7.unnested_pod, y: ((((x_5.unnested_pod) + ((((((((-1) + (719468))) - (CASE WHEN (((-1) + (719468)) >= 0) THEN 0 ELSE 146096 END))) // NULLIF(146097, 0)) * (400))))) + (CASE WHEN (x_7.unnested_pod <= 2) THEN 1 ELSE 0 END))}]) as unnested_pod) as x_8;