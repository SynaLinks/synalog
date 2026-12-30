-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  x_3 AS x
FROM
  UNNEST(TRANSFORM(ARRAY[0, 1], synalog_e -> ROW(synalog_e))) as pushkin(x_3)
WHERE
  (IF(CAST(ROW(x_3) AS ROW(a bigint)) IS NULL, NULL, ROW(CAST(ROW(x_3) AS ROW(a bigint)) IS NULL, ROW(CAST(ROW(x_3) AS ROW(a bigint)).a IS NULL, COALESCE(CAST(ROW(x_3) AS ROW(a bigint)).a <> CAST(ROW(x_3) AS ROW(a bigint)).a, false), CASE WHEN CAST(ROW(x_3) AS ROW(a bigint)).a = CAST(ROW(x_3) AS ROW(a bigint)).a THEN CAST(ROW(x_3) AS ROW(a bigint)).a ELSE 0 END))) = IF(CAST(ROW(x_3) AS ROW(a bigint)) IS NULL, NULL, ROW(CAST(ROW(x_3) AS ROW(a bigint)) IS NULL, ROW(CAST(ROW(x_3) AS ROW(a bigint)).a IS NULL, COALESCE(CAST(ROW(x_3) AS ROW(a bigint)).a <> CAST(ROW(x_3) AS ROW(a bigint)).a, false), CASE WHEN CAST(ROW(x_3) AS ROW(a bigint)).a = CAST(ROW(x_3) AS ROW(a bigint)).a THEN CAST(ROW(x_3) AS ROW(a bigint)).a ELSE 0 END)))) ORDER BY x;