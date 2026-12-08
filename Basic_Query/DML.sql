-- ======================================================
-- DML ( Data Manipulation Language )
-- ======================================================
USE MyDatabase
GO
SELECT *
	FROM persons
GO
-- ======================================================
--1.INSERT INTO (Manual Entry) กำหนด values เอง
-- ======================================================
SELECT GETDATE();

INSERT INTO persons (id, person_name, birth_date, phone)
VALUES
	(1,'Jenna','1992-07-23','0829924494'),
	(2,'Maha','1944-01-12','0826638832')
GO

SELECT *
	FROM persons
GO

-------------------------------------------------------
SELECT * 
	FROM dbo.customers;
GO
INSERT INTO dbo.customers 
		(id, first_name, country, score)
	VALUES (6,'Angela','MAX',NULL),
			(7,'Maha','RUS',100),
			(8,'Sam','USA',NULL),
			(9,'Smith',NULL,200)
GO
SELECT * 
	FROM dbo.customers;
GO

INSERT INTO dbo.customers 
		(first_name, score, country, id)
	VALUES ('Sonata',250,'Germany',10)
GO

INSERT INTO dbo.customers 
	VALUES (11,'O''Donell','USA',350)
GO

-------------------------------------------------------
			-- id cannot be NULL
INSERT INTO dbo.customers (first_name,score)	-- this line not working cause there no column id
	VALUES ('Bohemia',550)						-- this line not working cause there no column id
-------------------------------------------------------

SELECT * 
	FROM dbo.customers;
GO

-- ======================================================
--2.INSERT INTO ... SELECT ย้ายข้อมูลจากอีกตารางมาใส่ (using SELECT)
-- ======================================================
SELECT * FROM persons;
GO

TRUNCATE TABLE persons;
GO

SELECT * FROM persons;
GO

SELECT * 
	FROM dbo.customers;
GO

INSERT INTO persons (id, person_name, birth_date, phone)
	SELECT id,
			first_name,
			NULL,
			'Unknow'
		FROM dbo.customers;
GO

SELECT * 
	FROM persons;
GO


-- ======================================================
--UPDATE
-- ======================================================
--UPDATE table_name
--SET col1 = val1
--	col2 = val2
-- WHERE <condition>

SELECT *
	FROM dbo.customers
GO

UPDATE dbo.customers
	SET score = 0
		WHERE id = 6

UPDATE dbo.customers
SET score = 0
		WHERE score IS NULL

UPDATE dbo.customers
	SET score = 0,
	country = 'UK'
		WHERE id = 9

SELECT *
	FROM dbo.customers
GO

-------------------------------------------------------

UPDATE persons
	SET birth_date = '1992-07-23'
	WHERE id = 1

SELECT * 
	FROM persons;
GO

-------------------------------------------------------
			-- not gonna work
UPDATE persons
	SET birth_date = ('1956-01-30','1998-08-23','1994-12-13')
	WHERE id = (2,3,4)
-------------------------------------------------------

--  CASE WHEN
--UPDATE table_name
--SET col2 = CASE id
--	WHEN id_x THEN val2
--  WHEN id_Y THEN val3
-- END
-- WHERE id IN (id_x, id_y)

UPDATE persons
SET birth_date = CASE id
    WHEN 2 THEN '1956-01-30'
    WHEN 3 THEN '1998-08-23'
    WHEN 4 THEN '1994-12-13'
END
WHERE id IN (2, 3, 4);
GO

--  UPDATE ... FROM (VALUES ...)
--UPDATE col_nickname
--SET col_nickname.colx = newcol_nickname.new_column_name
--	FROM table_name table_nickname
--  INNER JOIN (
--		VALUES
--		(x,y),
--		(x2,y2),
--		(x3,y3)
--) AS newcol_nickname(id, new_column_name)
--ON col_nickname.id = newcol_nickname.id

UPDATE p
SET p.birth_date = v.new_birth_date
FROM persons p
INNER JOIN (
    VALUES 
        (2, '1956-01-30'),
        (3, '1998-08-23'),
        (4, '1994-12-13')
) AS v(id, new_birth_date)
ON p.id = v.id;
GO

-- ======================================================
--DELETE / DELETE TABLE
-- ======================================================

--DELETE FROM table_name
--WHERE <condition>

DELETE FROM customers
	WHERE id >= 11
GO

SELECT *
	FROM customers
WHERE id >= 11
GO

DELETE FROM persons
	WHERE id >= 11
GO

SELECT *
	FROM persons
	WHERE id >= 11
GO

SELECT *
	FROM customers
GO

SELECT *
	FROM persons
GO

--DELETE TABLE table_name

-- ======================================================
--TRUNCATE TABLE
-- ======================================================

TRUNCATE TABLE persons

SELECT *
	FROM persons
GO

-- ======================================================
--DELETE VS TRUNCATE
-- ======================================================