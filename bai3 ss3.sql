-- input quét hàng triệu bản ghi, hàng chục cột
-- output FullName và Email

-- Để không làm hỏng hệ thống gửi mail tự động và đáp ứng đúng yêu cầu của Giám đốc, mệnh đề WHERE cần đủ 4 điều kiện:
-- Vị trí địa lý: City = 'Hà Nội'
-- Thời gian mua hàng: LastPurchaseDate <= '2026-04-01' (Không mua hàng hơn 6 tháng).
-- Tính khả dụng của Email: Email IS NOT NULL (Loại bỏ các trường hợp không có email để tránh Crash hệ thống).
-- Trạng thái tài khoản: Status != 'Locked' hoặc Status = 'Active' (Chỉ gửi cho những người có tài khoản đang hoạt động).


CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE,
    Status VARCHAR(20),
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, Status) VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-05-20', 'Active'), 
('Trần Thị B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),    
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),              
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'),  
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active'); 

SELECT 
    FullName, 
    Email
FROM 
    CUSTOMERS
WHERE 
    City = 'Hà Nội'               
    AND LastPurchaseDate <= '2026-04-01'    
    AND Email IS NOT NULL         
    AND Status = 'Active';             