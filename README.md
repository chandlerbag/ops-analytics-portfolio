# Ops Analytics Portfolio
**Goal:** Demonstrate data-quality checks, KPI reporting, and a quick ops dashboard-solo and reviewable in 5 minutes.

**What I built:**
- Synthetic dataset (**3200 rows**) across 3 lines (A/B/C) and 5 products
- **SQL quality checks** (6 rules) and **KPI analysis** queries
- A **1-page Excel dashboard** with KPIs and variance by shift
- **Charts:** cycle time distribution, throughput vs plan, and quality flags

**Highlights:**
- Avg cycle time: **44.6 min**
- Data quality flags: bad_qty=18, bad_time=14, bad_status=12
- Overall throughput: **93.9% of plan** (all shifts)

**How to review (5 min):**
1. Open `dashboard/ops_dashboard.xlsx` &rarr; `Summary_KPIs`, `Variance_by_Shift`, `Quality_Flags`
2. Skim `/sql/quality_checks.sql` and `/sql/analysis.sql`
3. View `/images/cycle_time_hist.png`, `/images/throughput_by_shift.png`, `/images/quality_flags.png`

**Data:** All data are synthetic CSVs that I generated for demonstration purposes.

**Folder Structure**
```
ops-analytics-portfolio/
  data/
    orders.csv
    shifts.csv
  sql/
    quality_checks.sql
    analysis.sql
  dashboard/
    ops_dashboard.xlsx
  tests/
    data_contract.md
  images/
    cycle_time_hist.png
    throughput_by_shift.png
    quality_flags.png
  README.md
```
