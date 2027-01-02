-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (LENGTH(null) <= LENGTH('a') AND SUBSTR('a', LENGTH('a') - LENGTH(null) + 1, LENGTH(null)) = null) AS v;