-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (LENGTH("a") <= LENGTH(null) AND SUBSTR(null, LENGTH(null) - LENGTH("a") + 1, LENGTH("a")) = "a") AS v;