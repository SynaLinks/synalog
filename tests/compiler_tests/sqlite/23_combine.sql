-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Items AS (SELECT * FROM (
  
    SELECT
      1 AS id,
      JSON_ARRAY('a', 'b') AS tags
   UNION ALL
  
    SELECT
      2 AS id,
      JSON_ARRAY('c') AS tags
   UNION ALL
  
    SELECT
      3 AS id,
      JSON_ARRAY('a', 'd', 'e') AS tags
  
) AS UNUSED_TABLE_NAME  ),
t_0_AllTags AS (SELECT
  ARRAY_CONCAT_AGG(Items.tags) AS synalog_value
FROM
  t_1_Items AS Items),
t_2_FilteredTags AS (SELECT
  ARRAY_CONCAT_AGG(CASE WHEN (JSON_ARRAY_LENGTH(t_3_Items.tags) > 1) THEN t_3_Items.tags ELSE JSON_ARRAY() END) AS synalog_value
FROM
  t_1_Items AS t_3_Items)
SELECT
  AllTags.synalog_value AS all_tags,
  FilteredTags.synalog_value AS filtered
FROM
  t_0_AllTags AS AllTags, t_2_FilteredTags AS FilteredTags;