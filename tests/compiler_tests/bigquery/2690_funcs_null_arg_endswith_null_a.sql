-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (LENGTH("a") <= LENGTH(CAST(null AS STRING)) AND SUBSTR(CAST(null AS STRING), LENGTH(CAST(null AS STRING)) - LENGTH("a") + 1, LENGTH("a")) = "a") AS v;