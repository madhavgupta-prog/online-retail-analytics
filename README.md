# Online Retail Business Analytics

End-to-end business analytics project: data cleaning, SQL analysis, RFM customer segmentation, and a Power BI dashboard.

## Dataset
[Online Retail II (UCI)](https://www.kaggle.com/datasets/mashlyn/online-retail-ii-uci) — ~1M transaction records from a UK-based online retailer (Dec 2009–Dec 2011).

## Tools Used
- **Python (pandas)** – data cleaning, RFM analysis
- **MySQL** – data storage, business queries
- **Power BI** – dashboard & visualization

## Workflow
1. Cleaned raw data in Python (removed cancellations, duplicates, invalid rows)
2. Loaded cleaned data into MySQL (`sales` table)
3. Wrote SQL queries for revenue by country, top products, monthly trends
4. Built RFM (Recency, Frequency, Monetary) model in Python to segment ~5,852 customers
5. Pushed RFM results to MySQL (`rfm_segments` table)
6. Connected Power BI to MySQL and built an interactive dashboard

## Key Insights
- UK contributes the majority of total revenue, showing high geographic dependency
- 1,508 customers fall into the "Lost" segment — a clear reactivation opportunity
- 1,290 "Champions" customers show the highest average spend — ideal for loyalty programs
- Revenue shows a strong seasonal spike towards Q4 (holiday season)

## Dashboard
![Dashboard](dashboard/dashboard_screenshot.png)

## SQL Queries
![Query](dashboard/test_results.png)

## Files
- `notebooks/01_cleaning.ipynb` — data cleaning & RFM analysis
- `sql/queries.sql` — business SQL queries
- `dashboard/retail_dashboard.pbix` — Power BI dashboard
