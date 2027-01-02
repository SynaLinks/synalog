-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  ARRAY_LENGTH(SPLIT(",a,", ",")) AS n,
  ARRAY_TO_STRING(SPLIT(",a,", ","), ",") AS s;