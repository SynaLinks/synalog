-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_S AS (SELECT * FROM VALUES
  (1, "oslo", "2026-01-03", "tea", 2, 3.5E0),
  (2, "oslo", "2026-01-17", "cake", null, 4.0E0),
  (3, "rome", "2026-02-02", "tea", 5, 3.0E0),
  (4, "rome", "2026-02-11", "coffee", 1, 2.5E0),
  (5, "rome", "2026-03-09", "cake", 3, 4.5E0),
  (6, "lima", "2026-03-21", "coffee", 4, 2.0E0),
  (7, "lima", "2026-01-30", "tea", null, 3.25E0),
  (8, "oslo", "2026-03-02", "coffee", 6, 2.75E0),
  (9, "lima", "2026-02-14", "cake", 2, 5.0E0)
AS UNUSED_TABLE_NAME(id, shop, day, product, qty, price)),
t_0_T AS (SELECT
  S.shop AS shop,
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(SLICE(SORT_ARRAY(COLLECT_LIST(STRUCT(S.price IS NULL AS missing, S.price AS value, S.id IS NULL AS none, S.id AS key, S.id AS arg))), 1, 1), s -> s.arg) END) AS l
FROM
  t_2_S AS S
GROUP BY 1)
SELECT
  T.shop AS shop,
  x_4 AS id
FROM
  t_0_T AS T, LATERAL (SELECT explode(T.l) AS x_4) AS pushkin ORDER BY shop NULLS LAST, id NULLS LAST;