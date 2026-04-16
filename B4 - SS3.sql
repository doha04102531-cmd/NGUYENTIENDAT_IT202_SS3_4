-- Phân tích: giải pháp em đưa ra là UPDATE bảng SET IsDeleted = 1 khi trạng thái = Canceled
--  để khi SELECT đưa ra điều kiện WHERE IsDeleted = 0


-- Select khi người bán hàng chỉ cần hiện thị đơn hàng thành công
UPDATE ORDERS
SET IsDeleted = 1
WHERE Status = 'Canceled';

SELECT *
FROM ORDERS
WHERE IsDeleted = '0';


-- Còn khi kế toán cần xem toàn bộ
SELECT * 
FROM ORDERS;