-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (LENGTH(CAST(null AS STRING)) <= LENGTH("a") AND SUBSTR("a", LENGTH("a") - LENGTH(CAST(null AS STRING)) + 1, LENGTH(CAST(null AS STRING))) = CAST(null AS STRING)) AS v;