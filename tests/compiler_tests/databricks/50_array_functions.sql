-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_Lists AS (SELECT * FROM VALUES
  (1, ARRAY(1, 2), ARRAY(3, 4)),
  (2, ARRAY(5), ARRAY(6, 7, 8))
AS UNUSED_TABLE_NAME(id, a, b)),
t_0_Concatenated AS (SELECT
  Lists.id AS id,
  ARRAY_SIZE(CONCAT(Lists.a, Lists.b)) AS total_size,
  (CASE WHEN 0 < 0 THEN NULL ELSE TRY_ELEMENT_AT(CONCAT(Lists.a, Lists.b), CAST(0 AS INT) + 1) END) AS head
FROM
  t_1_Lists AS Lists)
SELECT
  Concatenated.id AS id,
  Concatenated.total_size AS total_size,
  Concatenated.head AS head
FROM
  t_0_Concatenated AS Concatenated ORDER BY id NULLS LAST;