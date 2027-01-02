-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

-- Initializing ClickHouse environment.
SET join_use_nulls = 1;
SET allow_experimental_correlated_subqueries = 1;
SET aggregate_functions_null_for_empty = 1;
SET cast_keep_nullable = 1;
SET allow_experimental_nullable_tuple_type = 1;
SET transform_null_in = 1;
SET allow_suspicious_types_in_group_by = 1;
SET allow_suspicious_types_in_order_by = 1;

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
GROUP BY 1, 2)
SELECT
  Event.id AS id
FROM
  t_0_Event AS Event
WHERE
  NOT (Event."user" IS NOT NULL AND substringUTF8(Event."at", 1, 7) IS NOT NULL AND (if(toTypeName(Event."user") LIKE '%Float%' AND CAST(Event."user" AS Nullable(String)) = '-0', '0', CAST(Event."user" AS Nullable(String))), if(toTypeName(substringUTF8(Event."at", 1, 7)) LIKE '%Float%' AND CAST(substringUTF8(Event."at", 1, 7) AS Nullable(String)) = '-0', '0', CAST(substringUTF8(Event."at", 1, 7) AS Nullable(String)))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))), if(toTypeName(synalog_k1) LIKE '%Float%' AND CAST(synalog_k1 AS Nullable(String)) = '-0', '0', CAST(synalog_k1 AS Nullable(String))) FROM (SELECT
    Priced."user" AS synalog_k0,
    Priced.month AS synalog_k1
  FROM
    t_1_Priced AS Priced
  GROUP BY 1, 2) AS synalog_m)) AND
  (Event.kind = 'buy');