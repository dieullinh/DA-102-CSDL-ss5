-- DỌN DỮ LIỆU VÀ TẠO BẢNG KHÁCH HÀNG
-- Xóa bảng nếu đã tồn tại
DROP TABLE IF EXISTS Customers;

-- Tạo bảng Customers
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(255),
    Email VARCHAR(255),
    RegistrationDate DATE,
    City VARCHAR(100),
    Status VARCHAR(50) -- Ví dụ: 'Active', 'Inactive', 'Potential'
);

-- Chèn dữ liệu mẫu ban đầu
INSERT INTO Customers (CustomerID, FullName, Email, RegistrationDate, City, Status) VALUES
(1, 'Nguyen Van An', 'an.nguyen@email.com', '2023-01-15', 'Ho Chi Minh', 'Active'),
(2, 'Tran Thi Ba', 'ba.tran@email.com', '2023-02-20', 'Hanoi', 'Active'),
(3, 'Le Van Cuong', 'cuong.le@email.com', '2023-02-25', 'Da Nang', 'Inactive'),
(4, 'Pham Thi Dung', 'dung.pham@email.com', '2023-03-10', 'Hanoi', 'Potential'),
(5, 'Hoang Van Em', 'em.hoang@email.com', '2023-04-01', 'Ho Chi Minh', 'Active');


-- NHIỆM VỤ 1: THÊM DỮ LIỆU (INSERT)

INSERT INTO Customers (CustomerID, FullName, Email, RegistrationDate, City, Status)
VALUES (6, 'Ly Thi Giang', 'giang.ly@email.com', '2023-05-20', 'Can Tho', 'Potential');

-- NHIỆM VỤ 2: TRUY VẤN & PHÂN TÍCH DỮ LIỆU

-- Danh sách tên và email khách hàng
SELECT FullName, Email
FROM Customers;

--  Liệt kê các thành phố hiện có khách hàng (không trùng lặp)
SELECT DISTINCT City
FROM Customers;

-- Danh sách khách hàng đăng ký gần đây nhất (theo ngày giảm dần)
SELECT CustomerID, FullName, RegistrationDate
FROM Customers
ORDER BY RegistrationDate DESC;

-- Lọc khách hàng đang ở Hà Nội
SELECT *
FROM Customers
WHERE City = 'Hanoi';

-- Tìm khách hàng tiềm năng ở TP. HCM (thỏa mãn cả City và Status)
SELECT *
FROM Customers
WHERE City = 'Ho Chi Minh' AND Status = 'Active';

-- NHIỆM VỤ 3: CẬP NHẬT & XÓA DỮ LIỆU

-- Cập nhật trạng thái của khách hàng có CustomerID = 3 thành 'Active'
UPDATE Customers
SET Status = 'Active'
WHERE CustomerID = 3;

-- kiểm tra lại thay đổi
SELECT * 
FROM Customers
WHERE CustomerID = 3;

-- Xóa khách hàng có CustomerID = 4 (nhập sai)
DELETE FROM Customers
WHERE CustomerID = 4;

-- GHI CHÚ PHÂN TÍCH (COMMENT)
/*
✅ TÓM TẮT PHÂN TÍCH:
- Bảng Customers quản lý thông tin cơ bản của khách hàng tiềm năng và hiện hữu.
- Các truy vấn SELECT giúp phòng kinh doanh và marketing:
   + Gửi email hàng loạt (danh sách email).
   + Biết được khu vực thị trường hoạt động mạnh.
   + Xác định khách hàng mới để chăm sóc.
   + Lọc nhóm khách hàng mục tiêu theo khu vực và trạng thái.
- Câu lệnh UPDATE và DELETE giúp quản lý dữ liệu chính xác và luôn cập nhật.

⚠️ Lưu ý:
- Khi xóa dữ liệu (DELETE), nên sao lưu trước để tránh mất thông tin quan trọng.
- Có thể thay thế DELETE bằng “soft delete” (thêm cột ActiveFlag) nếu muốn lưu lại lịch sử khách hàng.
*/
