-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  CARDINALITY(ARRAY[2, 3]) AS n,
  (CASE WHEN 1 < 0 THEN NULL ELSE ELEMENT_AT(ARRAY[2, 3], 1 + 1) END) AS last;