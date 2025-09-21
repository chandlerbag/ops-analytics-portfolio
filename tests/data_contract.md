# Data Contract (Orders & Shifts)
**Objective:** Define minimal rules so dashboards and SLAs are reliable.

## Tables
### orders
- `order_id`: unique int
- `line_id`: in {'A','B','C'}
- `product`: one of {'Widget-X','Widget-Y','Gizmo-Alpha','Gizmo-Beta','Module-Prime'}
- `qty`: integer > 0
- `unit_cost`: decimal > 0
- `start_ts`, `end_ts`: ISO-8601 timestamps; `end_ts` >= `start_ts`
- `status`: in {'planned','in_progress','done','scrap'}

### shifts
- `date`: 'YYYY-MM-DD'
- `shift`: in {1,2,3}
- `operator_count`: integer >= 0
- `line`: in {'A','B','C'}
- `planned_units`, `actual_units`: integer >= 0
- `downtime_min`: integer >= 0

## Quality Checks
- No negative or null `qty`
- No `end_ts` before `start_ts`
- `status` constrained to allowed set
- No zero/negative `unit_cost`
- Long cycles (>24h) flagged
- No null timestamps
