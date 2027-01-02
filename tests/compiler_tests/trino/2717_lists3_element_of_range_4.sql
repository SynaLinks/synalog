-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN 4 < 0 THEN NULL ELSE ELEMENT_AT(FILTER(SEQUENCE(0, 5), x -> x < 5), 4 + 1) END) AS e;