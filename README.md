# Technology Market Analysis

A SQL and Power BI project exploring a global electronics retail dataset. The project uses SQLite to inspect and analyse the data, then Power BI to present selected sales metrics and trends.

## Project overview

The analysis focuses on:
- Exploring the structure and record counts of the supplied tables.
- Reviewing transaction volumes and units sold.
- Comparing transactions across currencies.
- Examining the product catalogue by category and brand.
- Joining sales records to product details to compare units sold.
- Presenting selected sales metrics in a Power BI report.

## Tools used

- **SQLite** — database storage and querying.
- **DB Browser for SQLite** — database inspection and SQL execution.
- **Power BI Desktop** — report and dashboard creation.

## Repository structure

```text
Technology-Market-Analysis/
├── Data/
│   ├── Data_Dictionary.csv
│   └── Stores.csv
└── SQL/
    └── technology_market_analysis.sql
```

## Dataset

The project uses the **Global Electronics Retailers** dataset. The CSV files contain customer, product, store, sales, exchange-rate and data-dictionary information.

The SQLite database contains these six tables:

| Table | Records |
|---|---:|
| Customers | 15,266 |
| Data_Dictionary | 37 |
| Exchange_Rates | 11,215 |
| Products | 2,517 |
| Sales | 62,884 |
| Stores | 67 |
| **Total** | **101,986** |

## Selected findings

- The Sales table contains **62,884 records**.
- The dataset records **197,757 units sold**.
- The Products table contains **2,517 products**.
- **Computers** recorded the highest unit volume among product categories in the SQL analysis, with **44,151 units**.
- **Contoso** recorded the highest unit volume among brands in the SQL analysis, with **49,827 units**.

These figures describe the supplied dataset and are not claims about real-world retail market share.

## Running the SQL analysis

1. Open `Technology_Market_Analysis.db` in DB Browser for SQLite.
2. Open `SQL/technology_market_analysis.sql`.
3. Execute the statements individually or by section.

The SQL script includes table inspection, record counts, transaction summaries, currency breakdowns, product-category and brand analysis, and sales-to-products joins.

## Remaining project assets

The original project archive also contains the larger customer, exchange-rate, product and sales CSV files, the Power BI report, and the SQLite database. Those assets still need to be added to this repository; the current GitHub connection could create the documentation and smaller text files, but could not transfer the larger files from the uploaded archive.

## Notes and limitations

- The project is an exploratory analysis of the supplied dataset.
- The `Order Date` values are stored as text in day/month/year format. Date-based analysis should account for that format before interpreting chronological trends.
- Currency transaction counts are counts of records by currency; they are not converted revenue totals.
