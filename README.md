\# Retail Sales Analysis Project



\## Project Overview

This project analyzes retail sales data to understand business performance, product sales, customer spending, profitability, and payment trends.



The project uses SQL (PostgreSQL) for data analysis and Power BI for interactive dashboard development.



\## Tools \& Technologies

\- PostgreSQL

\- SQL

\- Power BI

\- DAX

\- Microsoft Excel (project support)



\## Database Tables

The database contains five tables:

\- customers

\- products

\- orders

\- order\_items

\- payments



\## Project Activities

\- Database setup and data exploration

\- Data quality checks

\- Sales and profit analysis

\- Product and category performance analysis

\- Customer spending analysis

\- Payment status and payment method analysis

\- Power BI dashboard creation

\- Business insights and recommendations



\## Key Business Insights

\- Total order-item sales: 200,000

\- Total cost: 155,000

\- Estimated gross profit: 45,000

\- Profit margin: 22.50%

\- Total units sold: 7

\- Highest-selling product: Laptop

\- Highest-selling category: Electronics

\- Payment success rate: 60%



\## Data Quality Notes

\- Order 103 has an amount mismatch: the order table records 15,000, while its order items total 20,000.

\- Order 103 is Pending.

\- Order 105 is Cancelled.

\- Sales and profit figures above are calculated from all order items, including pending and cancelled orders. They should not be interpreted as completed sales or realized profit.

\- The dataset is small and contains only five customers and five orders.



\## Project Folder Structure

```text

Retail\_Sales\_Analysis\_Portfolio/

│

├── data/

│   └── sample\_data\_description.md

│

├── sql/

│   ├── 01\_database\_setup.sql

│   ├── 02\_data\_quality\_checks.sql

│   ├── 03\_sales\_analysis.sql

│   ├── 04\_customer\_analysis.sql

│   └── 05\_payment\_analysis.sql

│

├── dashboard/

│   ├── Retail\_Sales\_Analysis.pbix

│   └── dashboard\_screenshots/

│       └── retail\_sales\_dashboard.png

│

├── reports/

│   └── business\_insights.md

│

└── README.md

```



\## How to Explore This Project

1\. Review the database documentation in the `data` folder.

2\. Run the SQL scripts in PostgreSQL in the correct order.

3\. Open the Power BI file from the `dashboard` folder.

4\. Review the dashboard screenshot in `dashboard/dashboard\_screenshots`.

5\. Read the business insights report in the `reports` folder.



\## Project Purpose

This project demonstrates practical SQL querying, data analysis, data quality checking, business reporting, and Power BI dashboard development as part of a Data Analyst portfolio.

