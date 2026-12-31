-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (CASE WHEN null IS NULL OR 'a' IS NULL THEN NULL ELSE null REGEXP 'a' END) AS v;