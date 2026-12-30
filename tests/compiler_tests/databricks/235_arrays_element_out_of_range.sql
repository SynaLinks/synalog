-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN 5 < 0 THEN NULL ELSE TRY_ELEMENT_AT(ARRAY(1, 2), CAST(5 AS INT) + 1) END) AS e;