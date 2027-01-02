-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  '[' || (CASE WHEN LENGTH('ab') >= 4 THEN 'ab' ELSE RPAD('ab', 4, ' ') END) || ']' AS v;