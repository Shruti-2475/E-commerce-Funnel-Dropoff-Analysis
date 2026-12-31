# E-commerce Funnel Drop-off Analysis

A SQL project that analyses the e-commerce customer journey and identifies where users leave before completing a purchase.

## Objective

Measure conversion and drop-off across product views, cart additions, and purchases. Compare results by device and marketing channel to identify areas for improvement.

## Tools Used

- SQL (SQLite)
- Python 3
- DB Browser for SQLite

## Dataset

The project includes 20,000 users and 80,632 event records. The database contains two tables: `users` and `events`.

## Analysis

Eight SQL queries cover:

- Overall funnel conversion and drop-off
- Conversion by device and marketing channel
- Cart abandonment by product category
- Time taken to purchase
- Weekly conversion trends
- Device and channel performance ranking

## Key Findings

- 69.3% of users who added an item to their cart did not purchase.
- Desktop cart-to-purchase conversion was 46.2%, compared with 20.4% on mobile.
- Paid search had the highest purchase conversion among the listed channels (13.0%).
- Average time from first view to first purchase was 27.7 minutes.

## Project Files

- `01_schema.sql` – creates the database tables
- `02_funnel_queries.sql` – contains the eight analysis queries
- `funnel.db` – SQLite database
- `raw_events.csv` – source event data
- `results.md` – saved query outputs
- `run_sql_project.py` – runs the analysis and saves results

## How to Run

**Using Python:**

```bash
python run_sql_project.py
```

**Using DB Browser for SQLite:** Open `funnel.db`, go to **Execute SQL**, and run queries from `02_funnel_queries.sql`.

## Skills Demonstrated

SQL joins, CTEs, aggregations, `CASE WHEN`, window functions, date/time calculations, and conversion-rate analysis.
