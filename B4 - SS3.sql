-- Phân tích: giải pháp em đưa ra là UPDATE bảng SET IsDeleted = 1 khi trạng thái = Canceled (cách này không làm tăng tốc độ truy vấn)
--  để khi SELECT đưa ra điều kiện WHERE IsDeleted = 0
-- và cách 2 em nghĩ đó là lọc cái đơn hàng bị hùy rồi cho nó vào 1 bảng khác 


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
