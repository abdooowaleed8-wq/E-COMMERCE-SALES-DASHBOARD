# E-Commerce Sales Analysis

A SQL Server and Excel project for exploring the Brazilian E-Commerce Public Dataset by Olist. The SQL scripts focus on data profiling and quality checks across the marketplace's customers, orders, items, payments, reviews, products, sellers, and geolocation data. The accompanying Excel workbook includes two sales-analysis dashboards.

> The dashboards are delivered in Excel. This repository does not include a separate Power BI report or standalone application.

## Project Contents

| Path | Description |
| --- | --- |
| `sql/olist_data_quality_analysis.sql` | SQL Server queries for schema discovery, completeness, duplicate detection, invalid values, order timeline checks, and basic metric exploration. |
| `data/ecommerce_analysis_workbook.xlsx` | Excel workbook containing the `DB1` sales overview and `DB2` customer, delivery, and payments dashboards. |

## Dashboard Previews

### DB1: Sales Performance Overview

![DB1 sales dashboard with revenue, orders, customers, order status, products, categories, and state performance](assets/dashboard-db1.png)

### DB2: Customer, Delivery, and Payments

![DB2 dashboard with delivery time, payment types, customer locations, and review scores](assets/dashboard-db2.png)

## Analysis Areas

- **Customers:** identifier uniqueness, missing city/state values, and postal-code checks.
- **Orders:** status distribution, missing fields, duplicate order IDs, and timestamp sequence validation.
- **Order items:** duplicate order-item pairs, missing values, invalid prices or freight, and shipping dates.
- **Payments:** payment type distribution, duplicate sequence checks, and invalid amounts or installment counts.
- **Reviews:** score range and average, missing fields, and duplicate review IDs.
- **Products and sellers:** key completeness, duplicate identifiers, and product dimension checks.
- **Geolocation:** table schema and data profiling queries.

## Requirements

- Microsoft SQL Server and SQL Server Management Studio (SSMS), Azure Data Studio, or another SQL Server client.
- An Olist dataset loaded into a database named `Olist_Ecommerce_Analysis`.
- The source tables referenced by the script, such as `olist_customers_dataset` and `olist_orders_dataset`.
- Microsoft Excel or a compatible spreadsheet application to open the workbook.

## Getting Started

1. Load the Olist dataset into SQL Server and create or rename the database to `Olist_Ecommerce_Analysis`.
2. Open `sql/olist_data_quality_analysis.sql` in your SQL Server client.
3. Run the script in sections. It includes `USE` and `GO` statements, so execute it in a SQL Server-compatible environment.
4. Open `data/ecommerce_analysis_workbook.xlsx` to inspect the supplied workbook sheets.

The SQL file is a working analysis script and contains exploratory queries, including some `SELECT *` statements. Review a section before running it against a production database. One customer lookup uses `<customer_unique_id>` as a placeholder; replace it with a value from your own authorized dataset when needed.

## Dataset

The project is based on the Brazilian E-Commerce Public Dataset by Olist, commonly distributed through Kaggle. Dataset files are not included in this repository. Obtain the data from its publisher and follow the dataset's terms of use before redistribution.

## Limitations

- No dashboard application, Power BI report, or presentation file is included in the current project files.
- The Excel workbook is included as provided; its contents have not been independently validated.
- Some queries assume the standard Olist table and column names and may need adjustment for a customized schema.

## License

No project license is currently specified. Unless a license is added, reuse of this project's code is not explicitly granted. The dataset may have separate terms set by its publisher.