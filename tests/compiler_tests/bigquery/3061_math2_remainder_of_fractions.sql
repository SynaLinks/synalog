-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  (MOD(CAST(7.5 AS BIGNUMERIC), NULLIF(CAST(2 AS BIGNUMERIC), 0))) AS a,
  - (MOD(CAST(7.5 AS BIGNUMERIC), NULLIF(CAST(2 AS BIGNUMERIC), 0))) AS b,
  (MOD(CAST(5.5 AS BIGNUMERIC), NULLIF(CAST(2.5 AS BIGNUMERIC), 0))) AS c;