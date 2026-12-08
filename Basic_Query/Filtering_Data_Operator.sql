-- ======================================================
-- Filtering Data
-- ======================================================

-- ======================================================
-- Comparison Operators ( Comparison two things )
-- ======================================================

--  Condition  -->>   [ Expression ] [ Operator ] [ Expression ]
-- Col1 = Col2			first_name = last_name
-- Col1 = Value			first_name = 'John'
-- Funcion = Value		UPPER(first_name) = 'JOHN'
-- Expression = Value	PRICE * Quantity = 1000
-- Subquery = Value		( SELECT AVG(sales) FROM orders ) = 1000    <<--- Advance

SELECT * 
	FROM customers
	WHERE country = 'Germany'
GO

SELECT *
	FROM customers
	WHERE country != 'Germany'
GO

SELECT *
	FROM customers
	WHERE country <> 'Germany'
GO

SELECT *
	FROM customers
	WHERE score > 500
GO

SELECT *
	FROM customers
	WHERE score >= 500
GO

SELECT *
	FROM customers
	WHERE score < 500
GO

SELECT *
	FROM customers
	WHERE score <= 500
GO


-- ======================================================
-- Logical Operators ( AND, OR, NOT )
-- ======================================================
SELECT *
	FROM customers
	WHERE country = 'USA' AND score != 0
GO

SELECT *
	FROM customers
	WHERE country = 'Germany' OR country = 'UK'
	ORDER BY country ASC, score DESC
GO

SELECT *
	FROM customers
	WHERE score <= 500 AND score != 0
GO

SELECT *
	FROM customers
	WHERE score >= 500 AND score <= 750
GO

SELECT *
	FROM orders
	WHERE sales = 10 OR order_id >= 1003
GO

SELECT *
	FROM orders
	WHERE sales = 10 OR sales > 20
GO

SELECT *
	FROM customers
	WHERE NOT country = 'Germany'
GO

SELECT *
	FROM customers
	WHERE NOT score <= 500
GO

-- ======================================================
-- BETWEEN    <<---- Range
-- ======================================================

SELECT *
	FROM customers
	WHERE score BETWEEN 500 AND 750
GO
-- same as
SELECT *
	FROM customers
	WHERE score >= 500 AND score <= 750
GO
-- i suggest bottom one easy to read easy to organize


-- ======================================================
-- IN / NOT IN   <<---- Membership
-- check if a value exist in a list
-- ======================================================

SELECT *
	FROM customers
	WHERE country = 'Germany'
	OR country = 'USA'
	OR country = 'MAX'
	ORDER BY country ASC, score DESC
GO
-- same as
SELECT *
	FROM customers
	WHERE country IN ('Germany', 'USA', 'MAX')
	ORDER BY country ASC, score DESC
GO
-- i suggest bottom one easy to read easy to organize
-- NOT IN
SELECT *
	FROM customers
	WHERE country NOT IN ('Germany', 'USA', 'MAX')
	ORDER BY country ASC, score DESC
GO

-- ======================================================
-- LIKE   <<---- Search for a pattern
-- seacrh for a pattern in text
-- % mean Any
-- _ mean position exact 1
-- ======================================================

-- นำหน้าด้วย M
SELECT *
	FROM customers
	WHERE first_name LIKE 'M%'
GO

-- จบด้วย a
SELECT *
	FROM customers
	WHERE first_name LIKE '%a'
GO

-- จบด้วย in
SELECT *
	FROM customers
	WHERE first_name LIKE '%in'
GO

-- มี r ตรงไหนก็ได้
SELECT *
	FROM customers
	WHERE first_name LIKE '%r%'
GO

-- n อยู่ตัวที่ 2
SELECT *
	FROM customers
	WHERE first_name LIKE '_n%'
GO

-- m อยู่ตัวที่ 3
SELECT *
	FROM customers
	WHERE first_name LIKE '__m%'
GO