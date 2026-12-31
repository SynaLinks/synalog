-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN 'ab' IS NULL OR null IS NULL THEN NULL ELSE ARRAY_JOIN(REPEAT('ab', null), '') END) AS v;