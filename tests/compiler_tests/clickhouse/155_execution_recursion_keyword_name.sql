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
CREATE DATABASE IF NOT EXISTS synalog_home;

DROP TABLE IF EXISTS synalog_home.Select_sn_delta;
CREATE TABLE synalog_home.Select_sn_delta ENGINE = Memory AS WITH t_0_Select_MultBodyAggAux_f2 AS (SELECT * FROM (
  
    SELECT
      1 AS x
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Select_MultBodyAggAux_f2.x AS x
FROM
  t_0_Select_MultBodyAggAux_f2 AS Select_MultBodyAggAux_f2
GROUP BY 1;

-- Interacting with table synalog_home.Select_sn_delta

DROP TABLE IF EXISTS synalog_home.Select_sn_t0;
CREATE TABLE synalog_home.Select_sn_t0 ENGINE = Memory AS SELECT
  Select_sn_delta.x AS x
FROM
  synalog_home.Select_sn_delta AS Select_sn_delta
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Select_sn_t0

DROP TABLE IF EXISTS synalog_home.Select_sn_t1;
CREATE TABLE synalog_home.Select_sn_t1 ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Select_MultBodyAggAux_f3 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      Edge.b AS x
    FROM
      synalog_home.Select_sn_t0 AS Select_sn_t0, t_2_Edge AS Edge
    WHERE
      (Edge.a = Select_sn_t0.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Select_sn_r1 AS (SELECT
  Select_MultBodyAggAux_f3.x AS x
FROM
  t_1_Select_MultBodyAggAux_f3 AS Select_MultBodyAggAux_f3
GROUP BY 1)
SELECT
  Select_sn_r1.x AS x
FROM
  t_0_Select_sn_r1 AS Select_sn_r1
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Select_sn_t1

DROP TABLE IF EXISTS synalog_home.Select_sn_t2;
CREATE TABLE synalog_home.Select_sn_t2 ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Select_MultBodyAggAux_f4 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      Edge.b AS x
    FROM
      synalog_home.Select_sn_t1 AS Select_sn_t1, t_2_Edge AS Edge
    WHERE
      (Edge.a = Select_sn_t1.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Select_sn_r2 AS (SELECT
  Select_MultBodyAggAux_f4.x AS x
FROM
  t_1_Select_MultBodyAggAux_f4 AS Select_MultBodyAggAux_f4
GROUP BY 1)
SELECT
  Select_sn_r2.x AS x
FROM
  t_0_Select_sn_r2 AS Select_sn_r2
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Select_sn_t2

DROP TABLE IF EXISTS synalog_home.Select_sn_t3;
CREATE TABLE synalog_home.Select_sn_t3 ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Select_MultBodyAggAux_f5 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      Edge.b AS x
    FROM
      synalog_home.Select_sn_t2 AS Select_sn_t2, t_2_Edge AS Edge
    WHERE
      (Edge.a = Select_sn_t2.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Select_sn_r3 AS (SELECT
  Select_MultBodyAggAux_f5.x AS x
FROM
  t_1_Select_MultBodyAggAux_f5 AS Select_MultBodyAggAux_f5
GROUP BY 1)
SELECT
  Select_sn_r3.x AS x
FROM
  t_0_Select_sn_r3 AS Select_sn_r3
WHERE
  (1 = 0);

-- Interacting with table synalog_home.Select_sn_t3

DROP TABLE IF EXISTS synalog_home.Select_sn_full;
CREATE TABLE synalog_home.Select_sn_full ENGINE = Memory AS SELECT * FROM (
  
    SELECT
      Select_sn_delta.x AS x
    FROM
      synalog_home.Select_sn_delta AS Select_sn_delta
   UNION ALL
  
    SELECT
      Select_sn_t1.x AS x
    FROM
      synalog_home.Select_sn_t1 AS Select_sn_t1
   UNION ALL
  
    SELECT
      Select_sn_t2.x AS x
    FROM
      synalog_home.Select_sn_t2 AS Select_sn_t2
   UNION ALL
  
    SELECT
      Select_sn_t3.x AS x
    FROM
      synalog_home.Select_sn_t3 AS Select_sn_t3
  
) AS UNUSED_TABLE_NAME  ;

-- Interacting with table synalog_home.Select_sn_full

DROP TABLE IF EXISTS synalog_home.Select_sn_new;
CREATE TABLE synalog_home.Select_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Select_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      Edge.b AS x
    FROM
      synalog_home.Select_sn_delta AS Select_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge.a = Select_sn_delta.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Select_sn_step AS (SELECT
  Select_MultBodyAggAux_f6.x AS x
FROM
  t_1_Select_MultBodyAggAux_f6 AS Select_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  Select_sn_step.x AS x
FROM
  t_0_Select_sn_step AS Select_sn_step
WHERE
  NOT (if(toTypeName(Select_sn_step.x) LIKE '%Float%' AND CAST(Select_sn_step.x AS Nullable(String)) = '-0', '0', CAST(Select_sn_step.x AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    Select_sn_full.x AS synalog_k0
  FROM
    synalog_home.Select_sn_full AS Select_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.Select_sn_full SELECT * FROM synalog_home.Select_sn_new;

DROP TABLE IF EXISTS synalog_home.Select_sn_delta;
CREATE TABLE synalog_home.Select_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Select_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      Edge.b AS x
    FROM
      synalog_home.Select_sn_new AS Select_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge.a = Select_sn_new.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Select_sn_back_step AS (SELECT
  Select_MultBodyAggAux_f1.x AS x
FROM
  t_1_Select_MultBodyAggAux_f1 AS Select_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  Select_sn_back_step.x AS x
FROM
  t_0_Select_sn_back_step AS Select_sn_back_step
WHERE
  NOT (if(toTypeName(Select_sn_back_step.x) LIKE '%Float%' AND CAST(Select_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(Select_sn_back_step.x AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    Select_sn_full.x AS synalog_k0
  FROM
    synalog_home.Select_sn_full AS Select_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.Select_sn_full SELECT * FROM synalog_home.Select_sn_delta;

DROP TABLE IF EXISTS synalog_home.Select_sn_new;
CREATE TABLE synalog_home.Select_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Select_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      Edge.b AS x
    FROM
      synalog_home.Select_sn_delta AS Select_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge.a = Select_sn_delta.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Select_sn_step AS (SELECT
  Select_MultBodyAggAux_f6.x AS x
FROM
  t_1_Select_MultBodyAggAux_f6 AS Select_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  Select_sn_step.x AS x
FROM
  t_0_Select_sn_step AS Select_sn_step
WHERE
  NOT (if(toTypeName(Select_sn_step.x) LIKE '%Float%' AND CAST(Select_sn_step.x AS Nullable(String)) = '-0', '0', CAST(Select_sn_step.x AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    Select_sn_full.x AS synalog_k0
  FROM
    synalog_home.Select_sn_full AS Select_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.Select_sn_full SELECT * FROM synalog_home.Select_sn_new;

DROP TABLE IF EXISTS synalog_home.Select_sn_delta;
CREATE TABLE synalog_home.Select_sn_delta ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Select_MultBodyAggAux_f1 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      Edge.b AS x
    FROM
      synalog_home.Select_sn_new AS Select_sn_new, t_2_Edge AS Edge
    WHERE
      (Edge.a = Select_sn_new.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Select_sn_back_step AS (SELECT
  Select_MultBodyAggAux_f1.x AS x
FROM
  t_1_Select_MultBodyAggAux_f1 AS Select_MultBodyAggAux_f1
GROUP BY 1)
SELECT
  Select_sn_back_step.x AS x
FROM
  t_0_Select_sn_back_step AS Select_sn_back_step
WHERE
  NOT (if(toTypeName(Select_sn_back_step.x) LIKE '%Float%' AND CAST(Select_sn_back_step.x AS Nullable(String)) = '-0', '0', CAST(Select_sn_back_step.x AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    Select_sn_full.x AS synalog_k0
  FROM
    synalog_home.Select_sn_full AS Select_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.Select_sn_full SELECT * FROM synalog_home.Select_sn_delta;

DROP TABLE IF EXISTS synalog_home.Select_sn_new;
CREATE TABLE synalog_home.Select_sn_new ENGINE = Memory AS WITH t_2_Edge AS (SELECT * FROM (
  
    SELECT
      1 AS a,
      2 AS b
   UNION ALL
  
    SELECT
      2 AS a,
      3 AS b
  
) AS UNUSED_TABLE_NAME  ),
t_1_Select_MultBodyAggAux_f6 AS (SELECT * FROM (
  
    SELECT
      1 AS x
   UNION ALL
  
    SELECT
      Edge.b AS x
    FROM
      synalog_home.Select_sn_delta AS Select_sn_delta, t_2_Edge AS Edge
    WHERE
      (Edge.a = Select_sn_delta.x)
  
) AS UNUSED_TABLE_NAME  ),
t_0_Select_sn_step AS (SELECT
  Select_MultBodyAggAux_f6.x AS x
FROM
  t_1_Select_MultBodyAggAux_f6 AS Select_MultBodyAggAux_f6
GROUP BY 1)
SELECT
  Select_sn_step.x AS x
FROM
  t_0_Select_sn_step AS Select_sn_step
WHERE
  NOT (if(toTypeName(Select_sn_step.x) LIKE '%Float%' AND CAST(Select_sn_step.x AS Nullable(String)) = '-0', '0', CAST(Select_sn_step.x AS Nullable(String))) IN (SELECT if(toTypeName(synalog_k0) LIKE '%Float%' AND CAST(synalog_k0 AS Nullable(String)) = '-0', '0', CAST(synalog_k0 AS Nullable(String))) FROM (SELECT
    Select_sn_full.x AS synalog_k0
  FROM
    synalog_home.Select_sn_full AS Select_sn_full
  GROUP BY 1) AS synalog_m))
GROUP BY 1;

INSERT INTO synalog_home.Select_sn_full SELECT * FROM synalog_home.Select_sn_new;

SELECT
  (((SUM(1)) * toInt8(1)) + throwIf(ifNull(abs(toFloat64((SUM(1)) * toInt8(1))) < 3.7e19 AND abs(toFloat64((SUM(1)) * toInt8(1)) - (SUM(toFloat64(1)))) > 4.6e18, 0), 'integer overflow') /* overflow */) AS n
FROM
  synalog_home.Select_sn_full AS Select_sn_full;