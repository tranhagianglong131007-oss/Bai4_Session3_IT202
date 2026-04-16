/*
cách 1 : Xóa hoàn toàn các đơn hàng có trạng thái Canceled khỏi bảng
cách 2 : Không xóa dữ liệu khỏi bảng, chỉ đánh dấu đã xóa bằng cột: IsDeleted
Khi đó hệ thống sẽ ẩn các đơn bị hủy khỏi truy vấn bình thường nhưng vẫn giữ lại để kiểm toán.

cách 2 là lựa chọn tối ưu nhất vì trong bài toán vẫn cần dữ liệu để kiểm toán.
*/
CREATE DATABASE Bt04;
Use Bt04;


-- 1. Cấu trúc bảng đơn hàng hiện tại
CREATE TABLE ORDERS (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerName VARCHAR(100),
    OrderDate DATETIME,
    TotalAmount DECIMAL(18,2),
    Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'
    -- Giải pháp Soft Delete thường yêu cầu thêm cột này:
    IsDeleted TINYINT(1) DEFAULT 0
);

-- 2. Dữ liệu thực tế: Hỗn hợp đơn hàng thành công và đơn hàng bị hủy
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
('Nguyễn Văn A', '2023-01-10', 500000, 'Completed'),
('Khách hàng vãng lai', '2023-02-15', 1200000, 'Canceled'), -- "Rác" cần xử lý
('Trần Thị B', '2023-05-20', 300000, 'Canceled'), -- "Rác" cần xử lý
('Lê Văn C', '2024-01-05', 850000, 'Completed');

UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';

SELECT * FROM ORDERS
WHERE IsDeleted = 0;
