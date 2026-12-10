# Retail Operations & Sales Analytics (SQL Server)

## Project Overview
An end-to-end **SQL Server (T-SQL)** analytics project designed to analyze customer purchasing behavior, product category revenue, regional top spenders, and customer churn across retail operations.

## Database Tables
* **`Customers`**: Customer profiles, cities (`Hyderabad`, `Bengaluru`, `Visakhapatnam`, `Chennai`), and segments (`Retail`, `Corporate`, `VIP`).
* **`Products`**: Product catalog, categories (`Electronics`, `Furniture`, `Accessories`), and unit pricing.
* **`Orders`**: Transactional order records linked via Foreign Keys with a non-clustered index on `OrderDate`.

## SQL Concepts Demonstrated
* **Schema & Performance**: Normalized tables (`PRIMARY KEY`, `FOREIGN KEY`, `CHECK` constraints) and non-clustered indexing (`CREATE INDEX`).
* **Joins & Churn Analysis**: `INNER JOIN` for revenue reporting and `LEFT JOIN ... IS NULL` to identify inactive customers with zero orders.
* **CTEs & Window Functions**: Used `WITH` + `DENSE_RANK() OVER (PARTITION BY City ORDER BY ...)` to rank top-spending customers within each city.
* **BI & Reporting Layer**: Built `vw_SalesSummary` view for Power BI integration and `sp_GetCityRevenue` stored procedure for parameterized city reporting.

## Key Business Insights
1. **Top Revenue Category**: **Electronics** generates the highest delivered revenue (`₹4,79,000`), driven by laptop and monitor orders.
2. **Customer Churn Opportunity**: Isolated inactive customers (`Praveen Varma`) with zero orders for targeted retention campaigns.
3. **Regional Top Spenders**: Identified #1 revenue-contributing customers across Hyderabad, Bengaluru, Chennai, and Visakhapatnam.
