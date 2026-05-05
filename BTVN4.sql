/*
- Composite Index là chỉ mục trên nhiều cột, giúp tối ưu khi truy vấn có nhiều điều kiện cùng lúc.
- Nếu tạo 2 index riêng lẻ (Drug_Name) và (Expiry_Date), MySQL có thể chỉ dùng 1 cái hoặc kết hợp không hiệu quả.
- Composite Index (Drug_Name, Expiry_Date) sẽ hiệu quả hơn khi WHERE có đủ 2 cột theo thứ tự này.

- EXPLAIN dùng để xem MySQL có dùng index hay không.
- LIKE 'abc%' -> dùng được index (vì tìm từ đầu chuỗi).
- LIKE '%abc%' -> KHÔNG dùng được index → phải quét toàn bảng (full scan).

- Cách khắc phục:
  + Dùng LIKE 'abc%' nếu có thể
  + Hoặc dùng FULLTEXT INDEX để tìm kiếm gần đúng nhanh hơn
*/

DROP DATABASE IF EXISTS BTVN4;
CREATE DATABASE BTVN4;
USE BTVN4;

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity) 
VALUES
	('Paracetamol', 'B001', '2026-12-01', 100),
	('Paracetamol', 'B002', '2026-06-01', 150),
	('Aspirin', 'B003', '2025-11-01', 200),
	('Amoxicillin', 'B004', '2025-09-15', 120),
	('Paracetamol Extra', 'B005', '2026-03-10', 80);

CREATE INDEX idx_drug_name ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry_date ON Pharmacy_Inventory(Expiry_Date);

EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-07-01';

DROP INDEX idx_drug_name ON Pharmacy_Inventory;
DROP INDEX idx_expiry_date ON Pharmacy_Inventory;

CREATE INDEX idx_drug_expiry 
ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-07-01';

EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'Para%';
