-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

SELECT
  IF(x_8 IS NULL, NULL, x_8.y) AS y,
  IF(x_8 IS NULL, NULL, x_8.m) AS m,
  IF(x_8 IS NULL, NULL, x_8.d) AS d
FROM
  UNNEST(TRANSFORM(ARRAY[((((-1) + (719468))) - ((((((((-1) + (719468))) - (CASE WHEN (((-1) + (719468)) >= 0) THEN 0 ELSE 146096 END))) / NULLIF(146097, 0)) * (146097))))], synalog_e -> ROW(synalog_e))) as pushkin(x_4), UNNEST(TRANSFORM(ARRAY[(((((x_4) - ((x_4) / NULLIF(1460, 0)))) + ((((x_4) / NULLIF(36524, 0)) - ((x_4) / NULLIF(146096, 0)))))) / NULLIF(365, 0)], synalog_e -> ROW(synalog_e))) as pushkin(x_5), UNNEST(TRANSFORM(ARRAY[((x_4) - (((((365) * (x_5))) + ((((x_5) / NULLIF(4, 0)) - ((x_5) / NULLIF(100, 0)))))))], synalog_e -> ROW(synalog_e))) as pushkin(x_6), UNNEST(TRANSFORM(ARRAY[(((((((5) * (x_6))) + (2))) / NULLIF(153, 0)) + (CASE WHEN ((((((5) * (x_6))) + (2))) / NULLIF(153, 0) < 10) THEN 3 ELSE -9 END))], synalog_e -> ROW(synalog_e))) as pushkin(x_7), UNNEST(TRANSFORM(ARRAY[CAST(ROW(((((x_6) - ((((((153) * ((((((5) * (x_6))) + (2))) / NULLIF(153, 0)))) + (2))) / NULLIF(5, 0)))) + (1)), x_7, ((((x_5) + ((((((((-1) + (719468))) - (CASE WHEN (((-1) + (719468)) >= 0) THEN 0 ELSE 146096 END))) / NULLIF(146097, 0)) * (400))))) + (CASE WHEN (x_7 <= 2) THEN 1 ELSE 0 END))) AS ROW(d bigint, m bigint, y bigint))], synalog_e -> ROW(synalog_e))) as pushkin(x_8);