# Week 2 SQL Query Development and Optimization

## Database
`Week2_SalesDB` — a small sales database created in MySQL Workbench.

## Tables
- Customers
- Products
- Orders
- OrderDetails

## Files
- `week2_sales_queries.sql`: table creation, sample data, retrieval, joins, aggregation, indexing, EXPLAIN, and UPDATE queries.
- `README.md`: project overview and execution notes.

## How to run
1. Open MySQL Workbench and connect to your local MySQL server.
2. Open `week2_sales_queries.sql`.
3. Run the script in sections, in order.
4. If you already inserted the sample records, do not run the INSERT statements again because the primary keys will cause duplicate-key errors. Run only the query sections you need.

## Optimization note
The project creates a composite index named `idx_orders_customer_date` on
`Orders(customer_id, order_date)`. In the recorded after-index EXPLAIN output,
MySQL showed `type = range` and selected `idx_orders_customer_date` in the
`key` column. The dataset is small, so execution-time comparisons may not
show a meaningful speed improvement. Record actual EXPLAIN output and timings
from your own Workbench session; do not invent performance numbers.

