-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_1_L AS (SELECT * FROM VALUES
  (1, ARRAY(1, 2, 3)),
  (2, ARRAY()),
  (3, ARRAY(7)),
  (4, ARRAY(5, 5, 9, 1)),
  (5, CAST(null AS ARRAY<DOUBLE>))
AS UNUSED_TABLE_NAME(k, l))
SELECT
  t_0_L.k AS k,
  ARRAY_SIZE((SELECT (CASE WHEN COUNT(*) = 0 THEN NULL ELSE ARRAY_SORT(ARRAY_DISTINCT(TRANSFORM(COLLECT_LIST(STRUCT(synalog_p.synalog_c0 AS v)), s -> s.v))) END) FROM LATERAL (SELECT explode(TRANSFORM(FILTER(COALESCE(t_0_L.l, ARRAY()), synalog_u0 -> (synalog_u0 > 0)), synalog_u0 -> synalog_u0)) AS synalog_c0) AS synalog_p)) AS v
FROM
  t_1_L AS t_0_L ORDER BY k NULLS LAST;