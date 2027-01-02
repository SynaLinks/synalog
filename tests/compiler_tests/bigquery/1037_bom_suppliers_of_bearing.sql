-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_23_Uses AS (SELECT * FROM (
  
    SELECT
      "bike" AS part,
      "frame" AS component,
      1 AS qty
   UNION ALL
  
    SELECT
      "bike" AS part,
      "wheel" AS component,
      2 AS qty
   UNION ALL
  
    SELECT
      "wheel" AS part,
      "rim" AS component,
      1 AS qty
   UNION ALL
  
    SELECT
      "wheel" AS part,
      "spoke" AS component,
      32 AS qty
   UNION ALL
  
    SELECT
      "wheel" AS part,
      "hub" AS component,
      1 AS qty
   UNION ALL
  
    SELECT
      "hub" AS part,
      "bearing" AS component,
      2 AS qty
   UNION ALL
  
    SELECT
      "frame" AS part,
      "tube" AS component,
      3 AS qty
   UNION ALL
  
    SELECT
      "scooter" AS part,
      "wheel" AS component,
      2 AS qty
   UNION ALL
  
    SELECT
      "scooter" AS part,
      "deck" AS component,
      1 AS qty
  
) AS UNUSED_TABLE_NAME  ),
t_20_Contains_MultBodyAggAux_recursive_head_f1 AS (SELECT * FROM (
  
    SELECT
      t_22_Uses.part AS part,
      t_22_Uses.component AS component
    FROM
      t_23_Uses AS t_22_Uses
  
) AS UNUSED_TABLE_NAME  ),
t_19_Contains_r0 AS (SELECT
  Contains_MultBodyAggAux_recursive_head_f1.part AS part,
  Contains_MultBodyAggAux_recursive_head_f1.component AS component
FROM
  t_20_Contains_MultBodyAggAux_recursive_head_f1 AS Contains_MultBodyAggAux_recursive_head_f1
GROUP BY part, component),
t_17_Contains_MultBodyAggAux_recursive_head_f2 AS (SELECT * FROM (
  
    SELECT
      Contains_r0.part AS part,
      t_18_Uses.component AS component
    FROM
      t_19_Contains_r0 AS Contains_r0, t_23_Uses AS t_18_Uses
    WHERE
      (t_18_Uses.part = Contains_r0.component)
   UNION ALL
  
    SELECT
      t_24_Uses.part AS part,
      t_24_Uses.component AS component
    FROM
      t_23_Uses AS t_24_Uses
  
) AS UNUSED_TABLE_NAME  ),
t_16_Contains_r1 AS (SELECT
  Contains_MultBodyAggAux_recursive_head_f2.part AS part,
  Contains_MultBodyAggAux_recursive_head_f2.component AS component
FROM
  t_17_Contains_MultBodyAggAux_recursive_head_f2 AS Contains_MultBodyAggAux_recursive_head_f2
GROUP BY part, component),
t_14_Contains_MultBodyAggAux_recursive_head_f3 AS (SELECT * FROM (
  
    SELECT
      Contains_r1.part AS part,
      t_15_Uses.component AS component
    FROM
      t_16_Contains_r1 AS Contains_r1, t_23_Uses AS t_15_Uses
    WHERE
      (t_15_Uses.part = Contains_r1.component)
   UNION ALL
  
    SELECT
      t_25_Uses.part AS part,
      t_25_Uses.component AS component
    FROM
      t_23_Uses AS t_25_Uses
  
) AS UNUSED_TABLE_NAME  ),
t_13_Contains_r2 AS (SELECT
  Contains_MultBodyAggAux_recursive_head_f3.part AS part,
  Contains_MultBodyAggAux_recursive_head_f3.component AS component
FROM
  t_14_Contains_MultBodyAggAux_recursive_head_f3 AS Contains_MultBodyAggAux_recursive_head_f3
GROUP BY part, component),
t_11_Contains_MultBodyAggAux_recursive_head_f4 AS (SELECT * FROM (
  
    SELECT
      Contains_r2.part AS part,
      t_12_Uses.component AS component
    FROM
      t_13_Contains_r2 AS Contains_r2, t_23_Uses AS t_12_Uses
    WHERE
      (t_12_Uses.part = Contains_r2.component)
   UNION ALL
  
    SELECT
      t_26_Uses.part AS part,
      t_26_Uses.component AS component
    FROM
      t_23_Uses AS t_26_Uses
  
) AS UNUSED_TABLE_NAME  ),
t_10_Contains_r3 AS (SELECT
  Contains_MultBodyAggAux_recursive_head_f4.part AS part,
  Contains_MultBodyAggAux_recursive_head_f4.component AS component
FROM
  t_11_Contains_MultBodyAggAux_recursive_head_f4 AS Contains_MultBodyAggAux_recursive_head_f4
GROUP BY part, component),
t_8_Contains_MultBodyAggAux_recursive_head_f5 AS (SELECT * FROM (
  
    SELECT
      Contains_r3.part AS part,
      t_9_Uses.component AS component
    FROM
      t_10_Contains_r3 AS Contains_r3, t_23_Uses AS t_9_Uses
    WHERE
      (t_9_Uses.part = Contains_r3.component)
   UNION ALL
  
    SELECT
      t_27_Uses.part AS part,
      t_27_Uses.component AS component
    FROM
      t_23_Uses AS t_27_Uses
  
) AS UNUSED_TABLE_NAME  ),
t_7_Contains_r4 AS (SELECT
  Contains_MultBodyAggAux_recursive_head_f5.part AS part,
  Contains_MultBodyAggAux_recursive_head_f5.component AS component
FROM
  t_8_Contains_MultBodyAggAux_recursive_head_f5 AS Contains_MultBodyAggAux_recursive_head_f5
GROUP BY part, component),
t_5_Contains_MultBodyAggAux_recursive_head_f6 AS (SELECT * FROM (
  
    SELECT
      Contains_r4.part AS part,
      t_6_Uses.component AS component
    FROM
      t_7_Contains_r4 AS Contains_r4, t_23_Uses AS t_6_Uses
    WHERE
      (t_6_Uses.part = Contains_r4.component)
   UNION ALL
  
    SELECT
      t_28_Uses.part AS part,
      t_28_Uses.component AS component
    FROM
      t_23_Uses AS t_28_Uses
  
) AS UNUSED_TABLE_NAME  ),
t_4_Contains_r5 AS (SELECT
  Contains_MultBodyAggAux_recursive_head_f6.part AS part,
  Contains_MultBodyAggAux_recursive_head_f6.component AS component
FROM
  t_5_Contains_MultBodyAggAux_recursive_head_f6 AS Contains_MultBodyAggAux_recursive_head_f6
GROUP BY part, component),
t_3_Contains_MultBodyAggAux_recursive_head_f7 AS (SELECT * FROM (
  
    SELECT
      Contains_r5.part AS part,
      Uses.component AS component
    FROM
      t_4_Contains_r5 AS Contains_r5, t_23_Uses AS Uses
    WHERE
      (Uses.part = Contains_r5.component)
   UNION ALL
  
    SELECT
      t_29_Uses.part AS part,
      t_29_Uses.component AS component
    FROM
      t_23_Uses AS t_29_Uses
  
) AS UNUSED_TABLE_NAME  ),
t_2_Contains AS (SELECT
  Contains_MultBodyAggAux_recursive_head_f7.part AS part,
  Contains_MultBodyAggAux_recursive_head_f7.component AS component
FROM
  t_3_Contains_MultBodyAggAux_recursive_head_f7 AS Contains_MultBodyAggAux_recursive_head_f7
GROUP BY part, component),
t_30_Supplies AS (SELECT * FROM (
  
    SELECT
      "rim" AS component,
      "acme" AS supplier
   UNION ALL
  
    SELECT
      "spoke" AS component,
      "acme" AS supplier
   UNION ALL
  
    SELECT
      "bearing" AS component,
      "bolt" AS supplier
   UNION ALL
  
    SELECT
      "tube" AS component,
      "steelco" AS supplier
   UNION ALL
  
    SELECT
      "deck" AS component,
      "steelco" AS supplier
   UNION ALL
  
    SELECT
      "hub" AS component,
      "bolt" AS supplier
  
) AS UNUSED_TABLE_NAME  ),
t_0_S_MultBodyAggAux AS (SELECT * FROM (
  
    SELECT
      Supplies.supplier AS supplier
    FROM
      t_2_Contains AS t_1_Contains, t_30_Supplies AS Supplies
    WHERE
      (t_1_Contains.part = "bearing") AND
      (Supplies.component = t_1_Contains.component)
   UNION ALL
  
    SELECT
      t_31_Supplies.supplier AS supplier
    FROM
      t_30_Supplies AS t_31_Supplies
    WHERE
      (t_31_Supplies.component = "bearing")
  
) AS UNUSED_TABLE_NAME  )
SELECT
  S_MultBodyAggAux.supplier AS supplier
FROM
  t_0_S_MultBodyAggAux AS S_MultBodyAggAux
GROUP BY supplier ORDER BY supplier NULLS LAST;