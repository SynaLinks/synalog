-- Compiled by SynaLog: logic programming for AI agents
-- SPDX-License-Identifier: Apache-2.0

CREATE TEMP FUNCTION IF NOT EXISTS synalog_order(json STRING, kind STRING) RETURNS STRING LANGUAGE js AS "if (json === null) return null; const number = (v) => { let t = String(v); const special = {'-Infinity': '0', 'Infinity': '4', 'NaN': '5'}[t]; if (special) return special; const negative = t[0] === '-'; if (negative) t = t.slice(1); const parts = t.toLowerCase().split('e'), digits = parts[0].split('.'); let d = digits.join(''), power = Number(parts[1] || 0) + digits[0].length; while (d[0] === '0') { d = d.slice(1); power--; } while (d[d.length - 1] === '0') d = d.slice(0, -1); if (d === '') return '2'; const key = String(power + 5000) + d; return negative ? '1' + Array.from(key).map(c => String(9 - Number(c))).join('') + '~' : '3' + key + ' '; }; const order = (v, k) => { if (v === null || v === undefined) return '~'; if (Array.isArray(k)) return v.map(e => '1' + order(e, k[0])).join('') + '0'; if (k === 'n') return number(v); if (k === 't') return Array.from(typeof v === 'object' ? JSON.stringify(v) : String(v)).map(c => '1' + c).join('') + '0'; return Object.keys(k).map(f => order(v[f], k[f])).join(''); }; return order(JSON.parse(json), JSON.parse(kind));";
WITH t_0_Emp AS (SELECT * FROM (
  
    SELECT
      "ann" AS name,
      "eng" AS dept,
      7000 AS salary,
      "paris" AS city
   UNION ALL
  
    SELECT
      "bob" AS name,
      "eng" AS dept,
      5200 AS salary,
      "lyon" AS city
   UNION ALL
  
    SELECT
      "cid" AS name,
      "ops" AS dept,
      4100 AS salary,
      "paris" AS city
   UNION ALL
  
    SELECT
      "dan" AS name,
      "ops" AS dept,
      3900 AS salary,
      "nice" AS city
   UNION ALL
  
    SELECT
      "eve" AS name,
      "sales" AS dept,
      6100 AS salary,
      "lyon" AS city
   UNION ALL
  
    SELECT
      "fay" AS name,
      "sales" AS dept,
      2800 AS salary,
      "paris" AS city
   UNION ALL
  
    SELECT
      "gus" AS name,
      "hr" AS dept,
      4500 AS salary,
      "nice" AS city
   UNION ALL
  
    SELECT
      "hal" AS name,
      "eng" AS dept,
      9100 AS salary,
      "nice" AS city
  
) AS UNUSED_TABLE_NAME  )
SELECT
  Emp.name AS name,
  Emp.dept AS dept,
  Emp.salary AS salary
FROM
  t_0_Emp AS Emp
WHERE
  (Emp.salary < 4500) AND
  (IF(STRUCT(Emp.city AS city, Emp.dept AS dept, Emp.salary AS salary) IS NULL, NULL, synalog_order(TO_JSON_STRING(STRUCT(Emp.city AS city, Emp.dept AS dept, Emp.salary AS salary)), "{\u0022city\u0022:\u0022t\u0022,\u0022dept\u0022:\u0022t\u0022,\u0022salary\u0022:\u0022n\u0022}")) = IF(STRUCT(Emp.city AS city, Emp.dept AS dept, Emp.salary AS salary) IS NULL, NULL, synalog_order(TO_JSON_STRING(STRUCT(Emp.city AS city, Emp.dept AS dept, Emp.salary AS salary)), "{\u0022city\u0022:\u0022t\u0022,\u0022dept\u0022:\u0022t\u0022,\u0022salary\u0022:\u0022n\u0022}"))) ORDER BY name NULLS LAST, dept NULLS LAST, salary NULLS LAST;