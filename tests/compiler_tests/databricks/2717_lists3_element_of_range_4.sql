-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN 4 < 0 THEN NULL ELSE TRY_ELEMENT_AT(FILTER(SEQUENCE(0, CAST(5 AS BIGINT)), x -> x < 5), CAST(4 AS INT) + 1) END) AS e;