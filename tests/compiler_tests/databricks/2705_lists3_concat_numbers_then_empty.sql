-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  ARRAY_SIZE(ARRAY(2, 3)) AS n,
  (CASE WHEN 0 < 0 THEN NULL ELSE TRY_ELEMENT_AT(ARRAY(2, 3), CAST(0 AS INT) + 1) END) AS first;