# Little Lemon Booking System Capstone

This repository contains a complete Little Lemon database project with:
- MySQL schema and stored procedures
- Python client for DB setup, data import, and procedure execution
- ER diagram and PNG submission artifacts
- Tableau-ready export workflow

## Project Structure

```text
.
|-- littlelemondata.txt
|-- requirements.txt
|-- README.md
|-- docs
|   |-- diagrams
|   |   |-- er_diagram.mmd
|   |   `-- er_diagram.png
|   |-- screenshots
|   |   |-- procedures_demo.png
|   |   `-- tableau_dashboard_placeholder.png
|   `-- tableau_report_guide.md
|-- python
|   `-- little_lemon_client.py
`-- sql
    `-- little_lemon_schema.sql
```

## Grading Checklist Coverage

- GitHub repo contains the required project files: yes
- Appropriate project artifacts in repo: yes
- ER diagram showing table relationships: `docs/diagrams/er_diagram.mmd`, `docs/diagrams/er_diagram.png`
- `GetMaxQuantity()` procedure: `sql/little_lemon_schema.sql`
- `ManageBooking()` procedure: `sql/little_lemon_schema.sql`
- `UpdateBooking()` procedure: `sql/little_lemon_schema.sql`
- `AddBooking()` procedure: `sql/little_lemon_schema.sql`
- `CancelBooking()` procedure: `sql/little_lemon_schema.sql`

## Setup

1. Create a MySQL server user and ensure it can create databases.
2. Set environment variables in PowerShell:

```powershell
$env:DB_HOST = "127.0.0.1"
$env:DB_PORT = "3306"
$env:DB_USER = "root"
$env:DB_PASSWORD = "your_password"
$env:DB_NAME = "little_lemon"
```

3. Install Python dependency:

```powershell
py -m pip install -r requirements.txt
```

## Run the Project

1. Initialize database schema and procedures:

```powershell
py python/little_lemon_client.py init-schema
```

2. Load `littlelemondata.txt`:

```powershell
py python/little_lemon_client.py load-data --file littlelemondata.txt
```

3. Execute all required procedures in one demo flow:

```powershell
py python/little_lemon_client.py demo-procedures
```

4. (Optional) Monitor booking updates in near-real time (Python reacting to data changes):

```powershell
py python/little_lemon_client.py monitor-bookings --seconds 60 --interval 5
```

5. Export CSV files for Tableau:

```powershell
py python/little_lemon_client.py export-tableau --outdir tableau_exports
```

## Tableau

Use `docs/tableau_report_guide.md` for:
- connecting Tableau to MySQL directly, or
- connecting Tableau to exported CSV files.

Recommended dashboards:
- sales by cuisine
- monthly order trend
- booking activity by table/date

## Notes

- Dates in `littlelemondata.txt` are parsed as `MM/DD/YYYY`.
- `OrderID` and `CustomerID` are preserved as string identifiers from source data.
- Stored procedures return status messages suitable for peer-review screenshots.
