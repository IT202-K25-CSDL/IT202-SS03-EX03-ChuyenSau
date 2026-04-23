DROP TABLE IF EXISTS CUSTOMERS;
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,    -- Ngày mua hàng cuối cùng
    Status VARCHAR(20),       -- Trạng thái tài khoản (Active, Locked...)
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status) VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), -- Khách tiềm năng (> 6 tháng)
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'), -- Mới mua (loại)
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),            -- Bẫy: Không có Email
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'), -- Bẫy: Tài khoản bị khóa
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');  -- Lỗi: Sai thành phố

-- Lấy Tên, Email khách ở Hà Nội, ngủ đông > 6 tháng, tránh crash hệ thống.

SELECT 
    FullName, 
    Email
FROM 
    CUSTOMERS
WHERE 
    City = 'Hà Nội'                          -- Chỉ lọc khách ở Hà Nội
    AND LastPurchaseDate < '2026-04-01'      -- Ngừng mua hàng trước 01/04/2026
    AND Email IS NOT NULL                    -- Loại bỏ người không có email
    AND Status <> 'Locked';                  -- Loại bỏ tài khoản bị khóa