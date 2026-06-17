# E-commerce Sales Analytics

End-to-end data analytics project covering the full pipeline from raw data to dashboard: Python for data transformation, SQL for querying, and Power BI for visualization.

## Project Overview
This project analyzes e-commerce sales data across regions, product categories, and time periods to surface business insights such as top-performing regions, sales trends over time, and category-level performance.

## Tools Used
- **Python (pandas)** — Data loading, date conversion, and feature engineering (extracting year/month/quarter, calculating profit margin, creating discount tiers)
- **SQL (SQLite)** — Querying the transformed data using aggregations, window functions, and subqueries
- **Power BI** — Interactive dashboard with KPI cards, a sales trend chart, regional and category breakdowns, and slicers for filtering

## Files
- `scripts/clean_data.py` — Python script for data transformation and feature engineering
- `scripts/queries.sql` — SQL queries (aggregation, window functions, subqueries)
- `data/` — Raw and transformed datasets
- `Ecommerce_Sales_Dashboard.pbix` — Power BI dashboard file

## Dashboard
The dashboard includes total sales, profit, and order count KPIs, a monthly sales trend, sales by region, sales by category, and interactive slicers for category, payment mode, and order year.
