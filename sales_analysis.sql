SELECT * FROM salesDataset
---Top 10
Select top 10 * from SalesDataset
---renaming
EXEC sp_rename 'SalesDataset', 'orders';
EXEC sp_rename 
    'orders.Price per Unit',
    'Price',
    'COLUMN';

---ttl Revenue 456,000
EXEC sp_columns orders;
ALTER TABLE orders
ALTER COLUMN quantity INT;

ALTER TABLE orders
ALTER COLUMN price DECIMAL(10,2);

SELECT 
    SUM(Quantity * Price) AS total_revenue
FROM orders;

---Monthly revenue
ALTER TABLE orders
ALTER COLUMN Date date

SELECT 
    FORMAT(Date, 'yyyy-MM') AS month,
    SUM(Quantity * Price) AS revenue
FROM orders
GROUP BY FORMAT(Date, 'yyyy-MM')
ORDER BY month;
---TOP 3 product categories
EXEC sp_rename 
    'orders.Product Category',
    'Product_category',
    'COLUMN';
SELECT TOP 3
    product_category,
    SUM(quantity * price) AS revenue
FROM orders
GROUP BY product_category
ORDER BY revenue DESC;

sales_analysis.sql


select * from order
# Sales Analysis Project (SQL)

**Description:**  
This project analyzes sales data using SQL Server to calculate total revenue, monthly revenue, and top products.  

**Tools Used:** SQL Server, SSMS  

**Key Skills:**  
- SQL queries (SELECT, SUM, GROUP BY)  
- Data type conversion (CAST, TRY_CAST)  
- Window functions (if used)  

**Queries included:**  
- Total revenue  
- Monthly revenue  
- Row-level total price calculation
