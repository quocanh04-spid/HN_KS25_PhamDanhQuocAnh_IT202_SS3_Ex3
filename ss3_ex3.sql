create database mydb;
use mydb;
CREATE TABLE CUSTOMERS (
    CustomerID INT PRIMARY KEY auto_increment,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    City VARCHAR(50),
    LastPurchaseDate DATE, 
    AccountStatus VARCHAR(20),
    Gender VARCHAR(10),
    DateOfBirth DATE,
    Points INT,
    Address VARCHAR(255)
);

INSERT INTO CUSTOMERS (FullName, Email, City, LastPurchaseDate, AccountStatus)
VALUES
('Nguyễn Văn A', 'anv@gmail.com', 'Hà Nội', '2025-10-20', 'Active'), -- Khách tiềm năng (hơn 6 tháng)
('Tran Thi B', 'btt@gmail.com', 'Hà Nội', '2026-02-10', 'Active'),   -- Mới (loại)
('Lê Văn C', NULL, 'Hà Nội', '2025-01-15', 'Active'),                -- Lỗi: Không có Email
('Phạm Minh D', 'dpm@gmail.com', 'Hà Nội', '2024-12-01', 'Locked'),  -- Lỗi: Tài khoản bị khóa
('Hoàng An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');   -- Lỗi: Sai thành phố

select FullName, Email
from CUSTOMERS
where AccountStatus = 'Active'
  and City = 'Hà Nội'
  and Email is not null 
  and LastPurchaseDate > '2025-10-01';