-- analysis.sql
-- Cycle time (mins) by line
SELECT line_id,
       AVG((JULIANDAY(end_ts)-JULIANDAY(start_ts))*1440) AS avg_cycle_min
FROM orders
WHERE status IN ('done','scrap')
GROUP BY line_id;

-- Yield vs. plan by date/shift/line
SELECT s.date, s.shift, s.line,
       SUM(s.actual_units) AS actual,
       SUM(s.planned_units) AS planned,
       ROUND((SUM(s.actual_units)*1.0 / NULLIF(SUM(s.planned_units),0))*100,1) AS pct_of_plan
FROM shifts s
GROUP BY s.date, s.shift, s.line;

-- Scrap rate (approx using orders table)
SELECT strftime('%Y-%m', start_ts) AS month,
       AVG(CASE WHEN status='scrap' THEN 1 ELSE 0 END) AS scrap_rate
FROM orders
GROUP BY month;
