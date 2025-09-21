-- quality_checks.sql
-- 1) Negative or null quantities
SELECT COUNT(*) AS bad_qty FROM orders WHERE qty IS NULL OR qty <= 0;

-- 2) End before start
SELECT COUNT(*) AS bad_time FROM orders WHERE end_ts < start_ts;

-- 3) Status not in allowed set
SELECT COUNT(*) AS bad_status FROM orders WHERE status NOT IN ('planned','in_progress','done','scrap');

-- 4) Zero or null unit cost
SELECT COUNT(*) AS bad_cost FROM orders WHERE unit_cost IS NULL OR unit_cost <= 0;

-- 5) Implausible long cycles (>24h)
SELECT COUNT(*) AS long_cycles
FROM orders
WHERE (JULIANDAY(end_ts) - JULIANDAY(start_ts)) * 24 > 24;

-- 6) Null timestamps
SELECT COUNT(*) AS null_ts FROM orders WHERE start_ts IS NULL OR end_ts IS NULL;
