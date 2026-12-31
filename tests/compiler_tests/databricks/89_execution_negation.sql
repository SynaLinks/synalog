-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Friend AS (SELECT * FROM VALUES
  ("a", "b"),
  ("b", "a")
AS UNUSED_TABLE_NAME(a, b))
SELECT
  x_3 AS name
FROM
  LATERAL (SELECT explode(ARRAY("a", "b", "c")) AS x_3) AS pushkin
WHERE
  ((SELECT
    MIN(1) AS synalog_value
  FROM
    t_0_Friend AS Friend
  WHERE
    (Friend.a = x_3)) IS NULL) ORDER BY name NULLS LAST;