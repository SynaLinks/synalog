-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN 0 < 0 THEN NULL ELSE ELEMENT_AT(SPLIT('a,b,c', ','), 0 + 1) END) AS e;