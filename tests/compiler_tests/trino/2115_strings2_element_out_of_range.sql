-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN 5 < 0 THEN NULL ELSE ELEMENT_AT(SPLIT('a,b', ','), 5 + 1) END) AS s;