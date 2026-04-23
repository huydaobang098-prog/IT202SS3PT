CREATE DATABASE user_db;
USE user_db;

-- 1. Tạo bảng ORDERS (chuẩn)
CREATE TABLE ORDERS (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerName VARCHAR(180),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18,2),
    Status VARCHAR(20),
    IsDeleted TINYINT(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Thêm dữ liệu đúng cú pháp
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'),
('Trần Thị B', '2023-05-20', 300000, 'Canceled'),
('Lê Văn C', '2024-01-05', 850000, 'Completed');

-- 3. Lấy đơn hàng hoàn thành
SELECT * 
FROM ORDERS 
WHERE Status = 'Completed';

-- 4. Soft delete: đánh dấu đơn bị hủy
UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';

-- 5. Lấy dữ liệu chưa bị xóa
SELECT OrderID, CustomerName, TotalAmount, OrderDate
FROM ORDERS
WHERE IsDeleted = 0;

-- 6. Xem toàn bộ dữ liệu
SELECT * FROM ORDERS;