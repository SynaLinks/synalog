-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing DuckDB environment.
create schema if not exists synalog_home;
-- Empty record, has to have a field by DuckDB syntax.
drop type if exists synalog_home.synalogrecord893574736 cascade; create type synalog_home.synalogrecord893574736 as struct(nirvana numeric);
create sequence if not exists synalog_home.eternal_logical_sequence;

WITH t_0_Classification AS (SELECT * FROM (
  
    SELECT
      x_8.unnested_pod AS col0,
      'small' AS col1
    FROM
      (select unnest(Range(10)) as unnested_pod) as x_8
    WHERE
      (x_8.unnested_pod < 3)
   UNION ALL
  
    SELECT
      x_13.unnested_pod AS col0,
      'medium' AS col1
    FROM
      (select unnest(Range(10)) as unnested_pod) as x_13
    WHERE
      (x_13.unnested_pod >= 3) AND
      (x_13.unnested_pod < 7)
   UNION ALL
  
    SELECT
      x_18.unnested_pod AS col0,
      'large' AS col1
    FROM
      (select unnest(Range(10)) as unnested_pod) as x_18
    WHERE
      (x_18.unnested_pod >= 7)
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Classification.col0 AS col0,
  Classification.col1 AS col1
FROM
  t_0_Classification AS Classification ORDER BY col0;