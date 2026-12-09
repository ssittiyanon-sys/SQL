-- ======================================================
-- combine table with JOIN and SET
-- Why we need these
-- 1. Recombine Data --> Big Picture
-- 2. Data Enrichment --> Extra Info
-- 3. Check Existence --> Filtering

-- ROWS -> SET 
-- COLUMNS -> JOINs

-- ======================================================
USE MyDatabase
GO

-- NO JOIN
SELECT *
	FROM customers;
GO

SELECT *
	FROM persons;
GO

SELECT *
	FROM orders;
GO

-- ======================================================
-- JOINs add column by Key Column
-- ======================================================

--INNER JOIN >>> Big Picture // Filtering
--Only Matching Rows from both table
--SELECT *
--FROM A
--INNER JOIN B
--ON A.Key = B.Key;
SELECT *
	FROM customers 
	INNER JOIN orders
		ON id = customer_id;
GO

SELECT id,
		first_name,
		order_id,
		sales
	FROM customers 
	INNER JOIN orders
		ON id = customer_id;
GO

SELECT customers.id,
		customers.first_name,
		orders.order_id,
		orders.sales
	FROM customers 
	INNER JOIN orders
		ON customers.id = orders.customer_id;
GO

SELECT c.id,
		c.first_name,
		o.order_id,
		o.sales
	FROM customers AS c
	INNER JOIN orders AS o
		ON c.id = o.customer_id;
GO

SELECT *
	FROM customers AS c
	INNER JOIN orders AS o
		ON c.id = o.customer_id;
GO

-- ======================================================
--LEFT JOIN >>> Data Enrichment "Extra Info" // Filtering with WHERE
--Return all rows from left and only matching from right
--if the right table that add is null will fill with null
-- ======================================================
SELECT *
	FROM customers AS c -- LEFT
	LEFT JOIN orders AS o -- RIGHT
		ON c.id = o.customer_id;
GO

--// Filtering with WHERE
SELECT *
	FROM customers AS c -- LEFT
	LEFT JOIN orders AS o -- RIGHT
		ON c.id = o.customer_id
	--WHERE c.id < 5;
	WHERE o.order_id < 1002 AND o.sales >= 20;
GO

-- ======================================================
--RIGHT JOIN >>> Data Enrichment "Extra Info" // Filtering with WHERE
-- ======================================================
SELECT *
	FROM customers AS c -- LEFT
	RIGHT JOIN orders AS o -- RIGHT
		ON o.customer_id = c.id;
GO

--// Filtering with WHERE
SELECT o.order_id,
		c.first_name,
		o.sales,
		o.order_date
	FROM customers AS c -- LEFT
	RIGHT JOIN orders AS o -- RIGHT
		ON o.customer_id = c.id
	--WHERE c.id <5;
	WHERE o.sales >= 20;
GO

--Get all customers along with thier orders,
--including orders without matching customers.
SELECT c.id,
		c.first_name,
		o.order_id,
		o.sales
	FROM customers AS c
	RIGHT JOIN orders AS o
		ON c.id = o.customer_id;
GO
-- same result as
SELECT c.id,
		c.first_name,
		o.order_id,
		o.sales
	FROM orders AS o
	LEFT JOIN customers AS c
		ON c.id = o.customer_id;
GO
-- prefer using bottom one

-- ======================================================
--FULL JOIN >>> Big Picture // Filtering with WHERE
--returns all rows from both tables (Everything)
-- ======================================================
SELECT *
	FROM customers AS c
	FULL JOIN orders AS o
		ON o.customer_id = c.id;
GO
-- same result as
SELECT *
	FROM orders AS o
	FULL JOIN customers AS c
		ON o.customer_id = c.id;
GO

--// Filtering with WHERE
SELECT c.id,
		c.first_name,
		o.order_id,
		o.sales
	FROM orders AS o
	FULL JOIN customers AS c
		ON o.customer_id = c.id
	WHERE o.sales >= 25 OR o.sales IS NULL;
GO


SELECT *
	FROM orders
GO

SELECT *
	FROM customers
GO

-- ======================================================
--LEFT ANTI JOIN
-- Using WHERE <x.Key> IS NULL
SELECT c.*
	FROM customers AS c
	LEFT JOIN orders AS o
		ON c.id = o.customer_id
	WHERE o.customer_id IS NULL;
GO

--RIGHT ANTI JOIN
-- Using WHERE <Key> IS NULL
SELECT *
	FROM customers AS c
	RIGHT JOIN orders AS o
		ON c.id = o.customer_id
GO

-------------- it is same result ---------------
SELECT *
	FROM orders
GO
SELECT *
	FROM customers
GO
--Get all orders without matching customers
SELECT *
	FROM customers AS c
	RIGHT JOIN orders AS o
		ON c.id = o.customer_id
	WHERE c.id IS NULL
GO
--Get all orders without matching customers Using LEFT JOIN
SELECT *
	FROM orders AS o
	LEFT JOIN customers AS c
		ON c.id = o.customer_id
	WHERE c.id IS NULL
GO
-------------- it is same result ---------------


--FULL ANTI JOIN
-- Using WHERE <x.Key> IS NULL OR <y.Key> IS NULL
SELECT *
	FROM orders AS o
	FULL JOIN customers AS c
		ON c.id = o.customer_id
	WHERE c.id IS NULL OR o.customer_id IS NULL
GO

--Get all customers along with thier orders, 
--but only for customers who placed an order without using INNER JOIN
--FULL ANTI JOIN but using WHERE <x.Key> IS NOT NULL AND <y.Key> IS NO NULL
SELECT *
	FROM orders AS o
	FULL JOIN customers AS c
		ON c.id = o.customer_id
	WHERE c.id IS NOT NULL AND o.customer_id IS NOT NULL
GO

--LEFT JOIN
SELECT *
	FROM customers AS c
	LEFT JOIN orders AS o
		ON c.id = o.customer_id
	WHERE o.customer_id IS NOT NULL


--CROSS JOIN
-- combines Every ro from Left with Every Row from Right
-- All possible Combinations -Cartersian Join-
--SELECT *
--FROM A
--CROSS JOIN B
SELECT *
	FROM customers AS c
	CROSS JOIN orders AS o
GO
--ใช้กับพวก product คู่กับ colors ไรงี้ หรืออย่างอื่น ที่ต้องการ variables เยอะๆ

-- ======================================================
-- SET operators add rows by Same Column 
-- ======================================================

-- UNION

-- UNION ALL

-- EXCEPT (MINUS)

-- INTERSECT

