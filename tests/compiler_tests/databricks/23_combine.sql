-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Items AS (SELECT * FROM VALUES
  (1, ARRAY("a", "b")),
  (2, ARRAY("c")),
  (3, ARRAY("a", "d", "e"))
AS UNUSED_TABLE_NAME(id, tags)),
t_0_AllTags AS (SELECT
  FLATTEN(COLLECT_LIST(Items.tags)) AS synalog_value
FROM
  t_1_Items AS Items
HAVING COUNT(*) >= 0),
t_2_FilteredTags AS (SELECT
  FLATTEN(COLLECT_LIST(CASE WHEN (ARRAY_SIZE(t_3_Items.tags) > 1) THEN t_3_Items.tags ELSE CAST(ARRAY() AS ARRAY<STRING>) END)) AS synalog_value
FROM
  t_1_Items AS t_3_Items
HAVING COUNT(*) >= 0)
SELECT
  AllTags.synalog_value AS all_tags,
  FilteredTags.synalog_value AS filtered
FROM
  t_0_AllTags AS AllTags, t_2_FilteredTags AS FilteredTags;