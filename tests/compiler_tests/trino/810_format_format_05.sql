-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  '[' || (CASE WHEN LENGTH('ab') >= 4 THEN 'ab' ELSE LPAD('ab', 4, ' ') END) || ']' AS v;