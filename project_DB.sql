CREATE DATABASE DBonline_order;
USE DBonline_order;

CREATE TABLE Students(
	Full_Name VARCHAR(512) NOT NULL,
	Nisitnumber BIGINT NOT NULL,
	CONSTRAINT pk_Students PRIMARY KEY (Nisitnumber)
);

CREATE TABLE Product_Orders(
	Products VARCHAR(150) NOT NULL,
	Class_Product VARCHAR(150) NOT NULL,
	Price INT NOT NULL,
    CONSTRAINT pk_Product_Orders PRIMARY KEY (Products, Price)
	
);

CREATE TABLE Ordering(
	OrderID INT AUTO_INCREMENT NOT NULL,
	Nisitnumber BIGINT NOT NULL,
	Date VARCHAR(50),
	Time VARCHAR(50),
	Products VARCHAR(150),
	Count_Product INT,
    Price INT,
	App_order VARCHAR(100),

    CONSTRAINT pk_Ordering 
        PRIMARY KEY (OrderID),

	CONSTRAINT fk_Order_Student
		FOREIGN KEY (Nisitnumber)
		REFERENCES Students(Nisitnumber),

    CONSTRAINT fk_Order_Product
        FOREIGN KEY (Products, Price)
        REFERENCES Product_Orders(Products, Price)

);

CREATE TABLE `tableName` (
    `ประทับเวลา` VARCHAR(100),
    `ที่อยู่อีเมล` VARCHAR(255),
    `รหัสนิสิต` BIGINT,
    `ชื่อ-นามสกุล` VARCHAR(512),
    `วันที่บันทึก` VARCHAR(50),
    `เวลา` VARCHAR(50),
    `สินค้า` VARCHAR(150),
    `ประเภทสินค้า` VARCHAR(150),
    `แอปพลิเคชันที่สั่งซื้อสินค้า` VARCHAR(100),
    `จำนวนสินค้า` INT,
    `ราคา` INT
);

INSERT INTO `tableName` (`ประทับเวลา`, `ที่อยู่อีเมล`, `รหัสนิสิต`, `ชื่อ-นามสกุล`, `วันที่บันทึก`, `เวลา`, `สินค้า`, `ประเภทสินค้า`, `แอปพลิเคชันที่สั่งซื้อสินค้า`, `จำนวนสินค้า`, `ราคา`) VALUES ('5/2/2026, 17:06:51', 'student1@ku.th', '6730000000', 'สมชาย ใจดี', '5/2/2026', '17:06:00', 'ลิปสติก', 'เครื่องสำอางค์', 'Tiktok Shop', '1', '166');
INSERT INTO `tableName` (`ประทับเวลา`, `ที่อยู่อีเมล`, `รหัสนิสิต`, `ชื่อ-นามสกุล`, `วันที่บันทึก`, `เวลา`, `สินค้า`, `ประเภทสินค้า`, `แอปพลิเคชันที่สั่งซื้อสินค้า`, `จำนวนสินค้า`, `ราคา`) VALUES ('6/2/2026, 13:08:07', 'student2@ku.th', '6730000001', 'ศรีสมร ดีใจ', '6/2/2026', '13:08:00', 'ก๋วยเตี๋ยว', 'อาหาร', 'Line Openchat', '2', '120');
INSERT INTO `tableName` (`ประทับเวลา`, `ที่อยู่อีเมล`, `รหัสนิสิต`, `ชื่อ-นามสกุล`, `วันที่บันทึก`, `เวลา`, `สินค้า`, `ประเภทสินค้า`, `แอปพลิเคชันที่สั่งซื้อสินค้า`, `จำนวนสินค้า`, `ราคา`) VALUES ('6/2/2026, 20:10:27', 'student3@ku.th', '6730000002', 'สมหมาย ใจกว้าง', '6/2/2026', '20:10:00', 'ข้าวผัดปลาหมึก', 'อาหาร', 'Lineman', '1', '60');
INSERT INTO `tableName` (`ประทับเวลา`, `ที่อยู่อีเมล`, `รหัสนิสิต`, `ชื่อ-นามสกุล`, `วันที่บันทึก`, `เวลา`, `สินค้า`, `ประเภทสินค้า`, `แอปพลิเคชันที่สั่งซื้อสินค้า`, `จำนวนสินค้า`, `ราคา`) VALUES ('7/2/2026, 11:15:03', 'student4@ku.th', '6730000003', 'สมหวัง ดีเยี่ยม', '7/2/2026', '11:15:00', 'ยาสีฟัน', 'ของใช้ทั่วไป', 'Shopee', '1', '44');
INSERT INTO `tableName` (`ประทับเวลา`, `ที่อยู่อีเมล`, `รหัสนิสิต`, `ชื่อ-นามสกุล`, `วันที่บันทึก`, `เวลา`, `สินค้า`, `ประเภทสินค้า`, `แอปพลิเคชันที่สั่งซื้อสินค้า`, `จำนวนสินค้า`, `ราคา`) VALUES ('7/2/2026, 23:34:33', 'student5@ku.th', '6730000004', 'สมหญิง ใจดี', '7/2/2026', '23:34:00', 'แชมพู', 'เครื่องสำอางค์', 'Shopee', '1', '100');

INSERT INTO Students (Full_Name, Nisitnumber) 
SELECT DISTINCT `ชื่อ-นามสกุล`, `รหัสนิสิต` FROM `tableName`
WHERE `รหัสนิสิต` IS NOT NULL;

INSERT INTO Product_Orders (Products, Class_Product, Price)
SELECT DISTINCT `สินค้า`, `ประเภทสินค้า`, `ราคา` FROM `tableName`
WHERE `สินค้า` IS NOT NULL AND `ราคา` IS NOT NULL;

INSERT INTO Ordering (Nisitnumber, Date, Time, Products, Count_Product, Price, App_order)
SELECT `รหัสนิสิต`, `วันที่บันทึก`, `เวลา`, `สินค้า`, `จำนวนสินค้า`, `ราคา`, `แอปพลิเคชันที่สั่งซื้อสินค้า` FROM `tableName`
WHERE `รหัสนิสิต` IS NOT NULL AND `สินค้า` IS NOT NULL;