-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_0_Value AS (SELECT * FROM VALUES
  (1, 1),
  (2, 2),
  (3, ((null) + (1)))
AS UNUSED_TABLE_NAME(id, x))
SELECT
  Value.id AS id,
  Value.x AS x,
  CASE WHEN (ARRAY_CONTAINS(FILTER(ARRAY(2, null), x -> x IS NOT NULL), Value.x)) THEN 1 ELSE 0 END AS found,
  CASE WHEN NOT (ARRAY_CONTAINS(FILTER(ARRAY(2, null), x -> x IS NOT NULL), Value.x)) THEN 1 ELSE 0 END AS missing
FROM
  t_0_Value AS Value ORDER BY id NULLS LAST;