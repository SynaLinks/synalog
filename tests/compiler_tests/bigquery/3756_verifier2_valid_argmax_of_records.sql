-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

CREATE TEMP FUNCTION IF NOT EXISTS synalog_order(json STRING, kind STRING) RETURNS STRING LANGUAGE js AS "if (json === null) return null; const number = (v) => { let t = String(v); const special = {'-Infinity': '0', 'Infinity': '4', 'NaN': '5'}[t]; if (special) return special; const negative = t[0] === '-'; if (negative) t = t.slice(1); const parts = t.toLowerCase().split('e'), digits = parts[0].split('.'); let d = digits.join(''), power = Number(parts[1] || 0) + digits[0].length; while (d[0] === '0') { d = d.slice(1); power--; } while (d[d.length - 1] === '0') d = d.slice(0, -1); if (d === '') return '2'; const key = String(power + 5000) + d; return negative ? '1' + Array.from(key).map(c => String(9 - Number(c))).join('') + '~' : '3' + key + ' '; }; const order = (v, k) => { if (v === null || v === undefined) return '~'; if (Array.isArray(k)) return v.map(e => '1' + order(e, k[0])).join('') + '0'; if (k === 'n') return number(v); if (k === 't') return Array.from(typeof v === 'object' ? JSON.stringify(v) : String(v)).map(c => '1' + c).join('') + '0'; return Object.keys(k).map(f => order(v[f], k[f])).join(''); }; return order(JSON.parse(json), JSON.parse(kind));";
WITH t_4_N AS (SELECT * FROM (
  
    SELECT
      1 AS n,
      "x" AS s
   UNION ALL
  
    SELECT
      2 AS n,
      "y" AS s
   UNION ALL
  
    SELECT
      3 AS n,
      "z" AS s
  
) AS UNUSED_TABLE_NAME  ),
t_1_A AS (SELECT
  ARRAY_AGG(STRUCT(t_2_N.n AS n, t_2_N.s AS s) order by t_2_N.n != t_2_N.n desc, [t_2_N.n][offset(0)] desc, IF(STRUCT(t_2_N.n AS n, t_2_N.s AS s) IS NULL, NULL, synalog_order(TO_JSON_STRING(STRUCT(t_2_N.n AS n, t_2_N.s AS s)), "{\u0022n\u0022:\u0022n\u0022,\u0022s\u0022:\u0022t\u0022}")) desc limit 1)[OFFSET(0)] AS best
FROM
  t_4_N AS t_2_N)
SELECT
  t_0_A.best.s AS s
FROM
  t_1_A AS t_0_A;