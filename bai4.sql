CREATE DATABASE session_10_bai_4;
USE session_10_bai_4;

CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity) VALUES
('Paracetamol', 'B001', '2026-01-01', 100),
('Paracetamol', 'B002', '2025-12-01', 150),
('Aspirin', 'B003', '2025-11-01', 200),
('Amoxicillin', 'B004', '2026-02-01', 120),
('Vitamin C', 'B005', '2025-10-01', 300),
('Panadol', 'B006', '2025-09-01', 180);

CREATE INDEX idx_drug_name ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry_date ON Pharmacy_Inventory(Expiry_Date);

CREATE INDEX idx_drug_expiry ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

-- So sánh 
EXPLAIN SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date = '2025-12-01';

-- Index đơn: dùng cho truy vấn 1 cột → nhẹ, linh hoạt nhưng kém hiệu quả khi lọc nhiều điều kiện.
-- Composite Index: dùng cho nhiều cột → nhanh hơn khi query đúng thứ tự cột, nhưng kém linh hoạt và tốn tài nguyên hơn.

EXPLAIN
SELECT * 
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'Para%';
