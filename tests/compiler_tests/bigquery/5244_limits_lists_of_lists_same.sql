-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

CREATE TEMP FUNCTION IF NOT EXISTS synalog_order(json STRING, kind STRING) RETURNS STRING LANGUAGE js AS "if (json === null) return null; const number = (v) => { let t = String(v); const special = {'-Infinity': '0', 'Infinity': '4', 'NaN': '5'}[t]; if (special) return special; const negative = t[0] === '-'; if (negative) t = t.slice(1); const parts = t.toLowerCase().split('e'), digits = parts[0].split('.'); let d = digits.join(''), power = Number(parts[1] || 0) + digits[0].length; while (d[0] === '0') { d = d.slice(1); power--; } while (d[d.length - 1] === '0') d = d.slice(0, -1); if (d === '') return '2'; const key = String(power + 5000) + d; return negative ? '1' + Array.from(key).map(c => String(9 - Number(c))).join('') + '~' : '3' + key + ' '; }; const order = (v, k) => { if (v === null || v === undefined) return '~'; if (Array.isArray(k)) return v.map(e => '1' + order(e, k[0])).join('') + '0'; if (k === 'n') return number(v); if (k === 't') return Array.from(typeof v === 'object' ? JSON.stringify(v) : String(v)).map(c => '1' + c).join('') + '0'; return Object.keys(k).map(f => order(v[f], k[f])).join(''); }; return order(JSON.parse(json), JSON.parse(kind));";
WITH t_1_L AS (SELECT * FROM (
  
    SELECT
      1 AS i,
      ARRAY[STRUCT(ARRAY[1, 2] AS synalog_l), STRUCT(ARRAY[3] AS synalog_l)] AS l
   UNION ALL
  
    SELECT
      2 AS i,
      ARRAY[STRUCT(ARRAY[3] AS synalog_l), STRUCT(ARRAY[1] AS synalog_l)] AS l
   UNION ALL
  
    SELECT
      3 AS i,
      ARRAY[STRUCT(ARRAY[7] AS synalog_l)] AS l
  
) AS UNUSED_TABLE_NAME  )
SELECT
  t_0_L.i AS i,
  4 AS j
FROM
  t_1_L AS t_0_L
WHERE
  (IF(t_0_L.l IS NULL, NULL, synalog_order(TO_JSON_STRING(t_0_L.l), "[{\u0022synalog_l\u0022:[\u0022n\u0022]}]")) = IF(ARRAY[STRUCT(ARRAY[1, 2] AS synalog_l), STRUCT(ARRAY[3] AS synalog_l)] IS NULL, NULL, synalog_order(TO_JSON_STRING(ARRAY[STRUCT(ARRAY[1, 2] AS synalog_l), STRUCT(ARRAY[3] AS synalog_l)]), "[{\u0022synalog_l\u0022:[\u0022n\u0022]}]")));