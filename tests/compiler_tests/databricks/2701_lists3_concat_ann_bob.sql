-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

WITH t_2_I AS (SELECT * FROM VALUES
  (1, "ann", "pen", 2.5E0, 3, 1),
  (1, "ann", "ink", 7.0E0, 1, 2),
  (2, "ann", "pad", 4.0E0, 2, 1),
  (3, "bob", "pen", 2.5E0, 10, 1),
  (3, "bob", "cap", 1.25E0, 4, 2),
  (3, "bob", "ink", 7.0E0, 2, 3),
  (4, "cid", "pad", 4.0E0, 1, 1),
  (5, "cid", "pen", 2.5E0, 1, 1),
  (5, "cid", "pen", 2.5E0, 2, 2)
AS UNUSED_TABLE_NAME(`order`, customer, item, price, qty, pos)),
t_1_A AS (SELECT
  I.customer AS customer,
  (CASE WHEN COUNT(*) = 0 THEN NULL ELSE TRANSFORM(COLLECT_LIST(STRUCT(I.item AS v)), s -> s.v) END) AS l
FROM
  t_2_I AS I
GROUP BY 1)
SELECT
  ARRAY_SIZE(CONCAT(A.l, t_0_A.l)) AS n,
  (ARRAY_CONTAINS(FILTER(CONCAT(A.l, t_0_A.l), x -> x IS NOT NULL), "cap")) AS has_cap
FROM
  t_1_A AS A, t_1_A AS t_0_A
WHERE
  (A.customer = "ann") AND
  (t_0_A.customer = "bob");