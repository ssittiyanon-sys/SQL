-- ======================================================
-- DDL ( Data Definition Language )
-- ======================================================

-- ======================================================
--CREATE TABLE
-- ======================================================
USE MyDatabase
GO

CREATE TABLE person (
	id INT NOT NULL,
	person_name NVARCHAR(50) NOT NULL,
	birth_date DATE,
	phone VARCHAR(15) NOT NULL
	CONSTRAINT pk_persons PRIMARY KEY (id)
);

	/*
	CONSTRAINT คือ กฎหรือข้อจำกัดที่ตั้งขึ้นเพื่อควบคุมความถูกต้องของข้อมูล (Data Integrity) ก่อนที่จะบันทึกลงในตาราง หากมีการเพิ่มหรือแก้ไขข้อมูลที่ผิดกฎ ระบบจะปฏิเสธการบันทึกนั้นทันที

	• PRIMARY KEY (PK) — ใช้ระบุตัวตนหลักของแต่ละแถว ข้อมูลห้ามซ้ำกัน และห้ามเป็นค่าว่าง (NULL) เช่น รหัสพนักงาน หรือรหัสสินค้า
	• FOREIGN KEY (FK) — ใช้เชื่อมความสัมพันธ์ระหว่าง 2 ตาราง โดยค่าที่ใส่ต้องมีอยู่จริงในตารางหลัก ป้องกันข้อมูลกำพร้า (เช่น สั่งซื้อสินค้าที่ไม่มีรหัสอยู่ในระบบ)
	• UNIQUE — บังคับให้ข้อมูลในคอลัมน์นั้นห้ามซ้ำกัน แต่ยังสามารถใส่ค่าว่าง (NULL) ได้ เช่น อีเมล หรือเลขบัตรประชาชน
	• NOT NULL — บังคับให้คอลัมน์นั้นต้องมีข้อมูล ห้ามปล่อยว่าง
	• CHECK — กำหนดเงื่อนไขเฉพาะเจาะจงตามธุรกิจ เช่น ราคาสินค้าต้องมากกว่า 0 (Price > 0) หรืออายุต้องตั้งแต่ 18 ปีขึ้นไป
	• DEFAULT — กำหนดค่าเริ่มต้นให้อัตโนมัติ หากผู้ใช้ไม่ได้ระบุค่าตอนเพิ่มข้อมูล เช่น วันที่สร้างรายการ (GETDATE()) หรือสถานะเริ่มต้นเป็น 'Active'
	*/

-- ======================================================
--how to rename the table
-- ======================================================
EXEC sp_rename 'person', 'persons';

SELECT * FROM persons;
GO

-- ======================================================
--ARTER TABLE
--ADD column_name DATATYPE Nullability/Auto-Increment/Constraints/Collation & Storage
--DROP COLUMN
-- ======================================================
--ADD a new column called email to the persons table

ALTER TABLE persons
	ADD email NVARCHAR(50) NOT NULL;
GO

ALTER TABLE persons
	DROP COLUMN phone; -- ไม่ต้องใส่ data type ถ้าเป็น drop column
GO


SELECT * FROM persons;
GO

-- ======================================================
--DROP TABLE
-- ======================================================

DROP TABLE persons;
GO