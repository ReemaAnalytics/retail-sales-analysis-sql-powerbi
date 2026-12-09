

\# Retail Sales Analysis — Data Documentation



\## 1. Project Database



Database Name: retail\_sales\_project



Database System: PostgreSQL



This database contains sample retail sales data

for analyzing products, customers, orders and payments.



\## 2. Database Tables



The database contains five tables:



1\. customers

2\. products

3\. orders

4\. order\_items

5\. payments



\## 3. Customers Table



Purpose:

Stores customer information.



Columns:



| Column | Data Type | Description |

|---|---|---|

| customer\_id | INT | Unique customer ID (Primary Key) |

| customer\_name | VARCHAR | Customer name |

| city | VARCHAR | Customer city |

| signup\_date | DATE | Customer registration date |



Total Records: 5



\## 4. Products Table



Purpose:

Stores product information and prices.



Columns:



| Column | Data Type | Description |

|---|---|---|

| product\_id | INT | Unique product ID (Primary Key) |

| product\_name | VARCHAR | Product name |

| category | VARCHAR | Product category |

| price | NUMERIC | Selling price |

| cost | NUMERIC | Product cost |



Total Records: 5



\## 5. Orders Table



Purpose:

Stores customer order information.



Columns:



| Column | Data Type | Description |

|---|---|---|

| order\_id | INT | Unique order ID (Primary Key) |

| customer\_id | INT | Customer reference (Foreign Key) |

| order\_date | DATE | Date of order |

| total\_amount | NUMERIC | Recorded order amount |

| order\_status | VARCHAR | Order status |



Total Records: 5



\## 6. Order Items Table



Purpose:

Stores products included in each order.



Columns:



| Column | Data Type | Description |

|---|---|---|

| order\_item\_id | INT | Unique order item ID (Primary Key) |

| order\_id | INT | Order reference (Foreign Key) |

| product\_id | INT | Product reference (Foreign Key) |

| quantity | INT | Quantity purchased |

| unit\_price | NUMERIC | Selling price per unit |



Total Records: 6



\## 7. Payments Table



Purpose:

Stores payment transaction information.



Columns:



| Column | Data Type | Description |

|---|---|---|

| payment\_id | INT | Unique payment ID (Primary Key) |

| order\_id | INT | Order reference (Foreign Key) |

| payment\_date | DATE | Payment date |

| payment\_method | VARCHAR | Payment method |

| payment\_amount | NUMERIC | Payment amount |

| payment\_status | VARCHAR | Payment status |



Total Records: 5



\## 8. Table Relationships



\- customers.customer\_id → orders.customer\_id

\- orders.order\_id → order\_items.order\_id

\- products.product\_id → order\_items.product\_id

\- orders.order\_id → payments.order\_id



Primary Keys uniquely identify records.

Foreign Keys connect related tables.



\## 9. Data Quality Notes



\- Order 103 has an amount mismatch.

\- Order 103 has Pending status.

\- Order 105 has Cancelled status.

\- Order-item analysis includes pending and cancelled orders.

\- The dataset contains only 5 customers and 5 orders.



\## 10. Dataset Limitations



This is a small sample dataset created for learning

and portfolio demonstration.



Its findings should not be treated as representative

of a large real-world retail business.



