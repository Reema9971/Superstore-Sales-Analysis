# Superstore Sales Analysis | Excel, MySQL & Power BI

An end-to-end data analytics portfolio project exploring sales performance, profitability, customer segments, product categories, and regional trends in a Superstore dataset covering **2014–2017**.

## Dashboard Preview

![Superstore Sales Performance Dashboard](Dashboard.png)

## Project Objective

Analyze historical sales data to answer business questions:
- How much revenue and profit did the store generate?
- Which categories, regions, and customer segments contribute most?
- Which products generate the highest sales?
- How do sales change over time?
- Where might profitability be improved?

## Tools & Workflow

| Tool | Use |
| --- | --- |
| Microsoft Excel | Data cleaning, checking missing values and potential duplicates |
| MySQL Workbench | SQL querying and business analysis |
| Power BI | Interactive report, KPI cards, trends and slicers |
| DAX | Measures for sales, profit, order count, customer count and profit margin |

**Workflow:** Raw dataset → Excel cleaning → Cleaned CSV → MySQL analysis → Power BI dashboard → Business insights.

## Dashboard KPIs

*Rounded values as displayed in the dashboard. Validate exact values against SQL before using them in external reporting.*

| KPI | Dashboard value |
| --- | ---: |
| Total Sales | 2.30M |
| Total Profit | 286.40K |
| Total Orders | 5K (rounded) |
| Profit Margin | 12.47% |
| Total Customers | 793 |

## Key Findings

1. **Category performance:** Technology generated the highest sales (approximately 836K), followed by Furniture (742K) and Office Supplies (719K).
2. **Regional profit:** The West region contributed the highest profit in the dashboard.
3. **Customer segments:** Consumer accounted for **50.56%** of sales, Corporate **30.74%**, and Home Office **18.70%**.
4. **Sales trend:** Annual sales increased from 2015 to 2017, with month-to-month variation.
5. **Loss-making area:** The SQL analysis identified **Tables** as a loss-making sub-category with total profit of **-17,725.59** (verify against the saved query output).

## Business Recommendations

- Investigate discount levels and margins within loss-making sub-categories, especially Tables.
- Compare regional profit margins and product mixes to understand why the West performs better.
- Evaluate category profitability alongside revenue before increasing investment in top-selling categories.
- Study repeat purchases and customer profitability by segment.
- Analyze monthly patterns before changing inventory or promotional plans.

## Project Files

| File | Description |
| --- | --- |
| [`superstore_cleaned_dataset.csv`](superstore_cleaned_dataset.csv) | Cleaned dataset for analysis |
| [`Superstore_Cleaned_dataset.xlsx`](Superstore_Cleaned_dataset.xlsx) | Excel cleaning workbook |
| [`superstore_analysis.sql`](superstore_analysis.sql) | SQL analysis queries |
| [`superstore_dashboard.pbix`](superstore_dashboard.pbix) | Power BI report file |
| [`Superstore Business Insights Document.docx`](Superstore%20Business%20Insights%20Document.docx) | Business insights and recommendations |
| [`Dashboard.png`](Dashboard.png) | Dashboard screenshot |

## How to Explore

1. View `Dashboard.png` for a quick overview.
2. Open `superstore_dashboard.pbix` in Power BI Desktop to interact with the report.
3. Review `superstore_analysis.sql` for the SQL calculations.
4. Read the Business Insights document for findings and recommendations.

## Dataset Source

[Super Store Dataset on Kaggle](https://www.kaggle.com/datasets/maxina/super-store-dataset)

## Author

**Reema**  
Data Analyst Portfolio Project

> **Note:** Values reflect the uploaded project dashboard and insights report. Currency is intentionally not specified because it has not yet been verified from the dataset metadata.
