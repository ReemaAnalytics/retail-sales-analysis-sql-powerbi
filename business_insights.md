\# Retail Sales Analysis — Business Insights Report



\## 1. Project Overview

This project analyzes retail sales data using PostgreSQL.

The analysis covers sales, products, customers, profitability,

and payment performance.



\## 2. Overall Business Performance



\- Total Order Item Sales: 200,000

\- Total Product Cost: 155,000

\- Estimated Gross Profit: 45,000

\- Total Units Sold: 7

\- Overall Profit Margin: 22.5%



\## 3. Product Performance



\- Laptop generated the highest sales of 100,000.

\- Mobile generated sales of 50,000.

\- Chair generated sales of 20,000.

\- Table generated sales of 20,000.

\- Headphones generated sales of 10,000.



Laptop is the top-selling product by sales value.



\## 4. Category Performance



\- Electronics Sales: 160,000

\- Furniture Sales: 40,000



Electronics contributed 80% of total order item sales.

Furniture contributed 20%.



\## 5. Customer Insights



\- Ali was the top customer with 105,000 in purchases.

\- Sara spent 50,000.

\- Ahmed spent 20,000.

\- Ayesha spent 20,000.

\- Usman spent 5,000.



Each customer placed one order in this sample dataset.

No repeat customers were identified.



\## 6. Payment Insights



\- Total Payment Transactions: 5

\- Successful Payments: 3

\- Pending Payments: 1

\- Failed Payments: 1

\- Payment Success Rate: 60%



Credit Card was used for 105,000 in payments.

Cash was used for 70,000.

Bank Transfer was used for 15,000.



\## 7. Business Recommendations



1\. Investigate why 40% of payment transactions were not marked Paid.

2\. Monitor failed and pending payments.

3\. Review Laptop inventory because it generated the highest sales value.

4\. Analyze Electronics performance to understand its strong contribution.

5\. Collect more customer data to identify repeat purchase behavior.



\## 8. Data Quality Issues and Limitations



\- Order 103 has an amount mismatch:

&#x20; recorded order amount is 15,000,

&#x20; while its order items total 20,000.

\- Order 105 is marked Cancelled, but its item value

&#x20; is included in the sales analysis.

\- Order 103 is Pending, but its item value is also included.

\- Therefore, 200,000 represents total recorded order-item value,

&#x20; not confirmed completed sales.

\- The estimated profit of 45,000 includes all recorded order items,

&#x20; including pending and cancelled orders.

\- The dataset contains only 5 customers and 5 orders.

&#x20; Results may not represent a real large retail business.



\## 9. Conclusion



The analysis shows that Electronics is the leading category

and Laptop is the highest-value product.



The payment success rate is 60%, which indicates that

payment performance needs further investigation.



Before making final business decisions, order amount

mismatches and cancelled or pending orders should be reviewed.

