# Tableau Reporting Guide

## Option A: Connect Tableau Directly to MySQL

1. Open Tableau Desktop.
2. Select `MySQL` as data source.
3. Use:
   - Server: `DB_HOST`
   - Port: `DB_PORT`
   - Database: `little_lemon`
   - Username/password from your MySQL setup
4. Add the `Orders`, `Menus`, and `Bookings` tables (or use custom SQL from below).

## Option B: Connect Tableau to Exported CSV Files

1. Run:
   ```powershell
   py python/little_lemon_client.py export-tableau --outdir tableau_exports
   ```
2. In Tableau, connect to:
   - `tableau_exports/sales_by_cuisine.csv`
   - `tableau_exports/monthly_sales.csv`
   - `tableau_exports/bookings_by_date.csv`

## Recommended Worksheets

1. Sales by Cuisine
   - Dimension: `CuisineName`
   - Measure: `TotalSales`
   - Chart: horizontal bar chart

2. Monthly Sales Trend
   - Dimension: `OrderMonth`
   - Measure: `MonthlySales`
   - Chart: line chart

3. Booking Activity
   - Dimensions: `BookingDate`, `TableNo`, `BookingStatus`
   - Measure: `BookingCount`
   - Chart: heatmap or stacked bars

## Recommended Dashboard

- Combine all three sheets:
  - top: KPI summary cards (total sales, total bookings)
  - left: cuisine sales
  - right: monthly trend
  - bottom: bookings by date/table

## Suggested Screenshot Evidence

- Save dashboard screenshot as PNG and store it in:
  - `docs/screenshots/tableau_dashboard_placeholder.png` (replace placeholder)
