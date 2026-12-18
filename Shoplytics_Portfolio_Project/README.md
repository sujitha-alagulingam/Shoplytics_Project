# Shoplytics – E-Commerce Sales and Customer Analysis

## Project objective
Analyze online orders to understand sales, product performance, customer activity, regional trends, and order outcomes.

## Dataset
- Generated synthetic practice data; not real company/customer data.
- 1000 unique orders after removing duplicate Order_IDs.
- 329 distinct customer IDs.
- Calendar year 2025; currency INR.
- Raw dataset intentionally contains 7 duplicate rows and 4 missing City values for cleaning practice.

## Tools
Excel, SQL (SQLite syntax), Python (pandas, matplotlib), Power BI.

## Cleaning performed
1. Removed duplicate records using Order_ID.
2. Replaced missing City values with Unknown.
3. Converted Order_Date to a date type.
4. Added Month as YYYY-MM for trend analysis.

## KPI results
- Total orders: 1000
- Unique customers: 329
- Recognized revenue: ₹12,071,057.76
- Profit: ₹2,550,494.83
- Average order value (delivered orders): ₹15,357.58
- Cancellation rate: 11.80%
- Return rate: 9.60%
- Repeat customer rate: 80.55%

## Dashboard plan
KPI cards: Total Orders, Total Revenue, Total Profit, Average Order Value, Cancellation Rate, Return Rate.
Charts: monthly revenue trend, revenue by category, top 10 products, revenue by region, order status distribution.
Slicers: Order Date, Region, Category, Customer Segment, Payment Method.

## Metric definitions
Recognized Revenue counts Delivered orders only. Cancelled and Returned orders have zero recognized revenue in this simulated dataset.
Average Order Value = Recognized Revenue / Delivered Orders.
Cancellation Rate = Cancelled Orders / Total Orders.
Return Rate = Returned Orders / Total Orders.

## Files
- data/shoplytics_raw_data.csv: raw data with intentional duplicates/missing values.
- data/shoplytics_clean_data.csv: cleaned dataset for SQL, Python and Power BI.
- data/Shoplytics_Data_Workbook.xlsx: Excel workbook with raw, clean and data dictionary sheets.
- sql/shoplytics_analysis.sql: SQL analysis queries.
- python/shoplytics_analysis.py: Python analysis and chart generation.
- powerbi/Shoplytics_Measures.dax: starter DAX measures.
- reports/Shoplytics_Analysis_Summary.xlsx: pre-calculated summary tables.

## Important
Use this as a learning portfolio project. Clearly label the dataset as simulated/synthetic; do not present it as real company data.
