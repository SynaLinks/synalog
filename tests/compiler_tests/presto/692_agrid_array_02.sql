-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN 3 < 0 THEN NULL ELSE ELEMENT_AT(FILTER(SEQUENCE(0, 4), x -> x < 4), 3 + 1) END) AS v;