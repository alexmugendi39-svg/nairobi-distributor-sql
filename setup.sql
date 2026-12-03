-- ============================================
-- Nairobi Distributor - SETUP for SQL Server (SSMS)
-- Run this in SSMS: File > Open > setup.sql > Execute (F5)
-- ============================================

-- 1. Create database (run alone first if error, then run rest)
CREATE DATABASE NairobiDistributor;
GO

USE NairobiDistributor;
GO

-- 2. Create tables
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name NVARCHAR(100) NOT NULL,
    county NVARCHAR(50) NOT NULL,
    account_tier NVARCHAR(20) NOT NULL
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date DATE NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
GO

-- 3. Insert customers
INSERT INTO customers VALUES
(1, 'Mama Mboga Supplies', 'Nairobi', 'Gold'),
(2, 'Rift Valley Retail', 'Nakuru', 'Silver'),
(3, 'Coastline Traders', 'Mombasa', 'Gold'),
(4, 'Mt Kenya Wholesalers', 'Nyeri', 'Bronze'),
(5, 'Lake Basin Distributors', 'Kisumu', 'Silver'),
(6, 'Capital Grocers', 'Nairobi', 'Platinum'),
(7, 'Isiolo Corner Shop', 'Isiolo', 'Bronze');
GO

-- 4. Insert orders
INSERT INTO orders VALUES
(101, 1, '2026-11-02', 45000), (102, 1, '2026-11-10', 52000),
(103, 1, '2026-11-18', 38000), (104, 1, '2026-11-25', 61000),
(105, 2, '2026-11-03', 22000), (106, 2, '2026-11-12', 19000),
(107, 3, '2026-11-05', 88000), (108, 3, '2026-11-15', 92000),
(109, 3, '2026-11-20', 75000), (110, 3, '2026-11-28', 81000),
(111, 4, '2026-11-07', 15000), (112, 4, '2026-11-14', 17000),
(113, 5, '2026-11-06', 34000), (114, 5, '2026-11-13', 36000),
(115, 5, '2026-11-21', 31000), (116, 5, '2026-11-27', 42000),
(117, 6, '2026-11-08', 120000), (118, 6, '2026-11-19', 98000),
(119, 6, '2026-11-26', 110000), (120, 6, '2026-11-30', 105000),
(121, 7, '2026-11-09', 12000), (122, 7, '2026-11-22', 14000);
GO

-- 5. Check it worked
SELECT * FROM customers;
SELECT * FROM orders;
GO

-- ============================================
-- QUERY 1: JOIN - Each order with account tier
-- ============================================
SELECT o.order_id, c.customer_name, c.county, c.account_tier, o.order_date, o.amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
ORDER BY o.order_id;
GO

-- ============================================
-- QUERY 2: Total spend, only customers with >3 orders
-- ============================================
SELECT c.customer_name, c.county, c.account_tier,
       COUNT(o.order_id) AS order_count,
       SUM(o.amount) AS total_spend
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_name, c.county, c.account_tier
HAVING COUNT(o.order_id) > 3
ORDER BY total_spend DESC;
GO

-- ============================================
-- QUERY 3: Top customer per county (window function)
-- ============================================
SELECT county, customer_name, account_tier, total_spend
FROM (
    SELECT c.county, c.customer_name, c.account_tier,
           SUM(o.amount) AS total_spend,
           ROW_NUMBER() OVER (PARTITION BY c.county ORDER BY SUM(o.amount) DESC) AS rn
    FROM orders o
    JOIN customers c ON o.customer_id = c.customer_id
    GROUP BY c.county, c.customer_name, c.account_tier
) t
WHERE rn = 1
ORDER BY total_spend DESC;
GO

-- ============================================
-- BONUS: Chart data - total spend per county
-- ============================================
SELECT c.county, SUM(o.amount) AS total_spend
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.county
ORDER BY total_spend DESC;
GO
