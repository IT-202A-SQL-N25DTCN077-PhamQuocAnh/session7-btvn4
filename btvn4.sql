-- 1. Đề xuất Đa giải pháp (Luồng tư duy): \
-- Hướng tiếp cận 1 (Lọc Trễ - Bad Practice): Không sử dụng mệnh đề WHERE. Gom nhóm (GROUP BY) toàn bộ dữ liệu của khách sạn (kể cả đơn 
-- Hủy, đơn Lỗi), sau đó dùng mệnh đề HAVING để kết hợp hàm tính toán và kiểm tra trạng thái thành công.
-- Hướng tiếp cận 2 (Lọc Sớm - Clean Code): Sử dụng mệnh đề WHERE để loại bỏ các đơn Hủy/Lỗi ngay từ đầu, sau đó mới GROUP BY và dùng HAVING 
-- để kiểm tra điều kiện số lượng (>= 50) và doanh thu trung bình (> 3.000.000).


-- Bảng so sánh & Đánh giá (Trade-off): Phân tích sự khác biệt về mặt Hiệu năng (Performance) giữa 2 cách làm trên. Hãy trả lời câu hỏi: 
-- Việc gom nhóm hàng triệu đơn hàng thất bại ở Cách 1 rồi mới vứt đi bằng HAVING sẽ gây ra gánh nặng gì cho RAM và CPU của máy chủ Database so 
-- với Cách 2?
-- Về mặt hiệu năng của cách 1 thì bị ảnh hưởng khá nhiều khi những trường hợp hủy đơn vẫn được giữ lại và phân nhóm và sau khi phân nhóm rồi
-- nó mới lọc thì ảnh hưởng đến hiệu suất duyệt và trả kết quả. Còn cách 2 thì ngược lại việc lọc đi các trường hợp hủy đơn trước giúp hệ
-- hệ thống lọc bớt đi giảm số lần duyệt tăng tốc độ trả kết quả
-- Trả lời câu hỏi: Việc gom nhóm hàng triệu đơn hàng thất bại ở Cách 1 rồi mới vứt đi bằng HAVING sẽ gây ra gánh nặng rất nhiều khi không 
-- giảm nhẹ dung lượng trong ram làm nặng nè và giảm hiệu suất của cpu của máy chủ Database khiến hiệu năng công việc ảnh hưởng so với cách 2


-- Thực thi: Viết câu lệnh SQL hoàn chỉnh và tối ưu nhất (theo Cách 2) để xuất ra danh sách hotel_id thỏa mãn yêu cầu nghiệp vụ.

-- Giả định: mỗi dòng là một booking của hotel
-- Trong thực tế nên tách bảng hotels và bookings
CREATE DATABASE hotel_db;
USE hotel_db;

CREATE TABLE hotels (
	id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    status ENUM('COMPLETED', 'CANCELLED') NOT NULL,
    total_price DECIMAL(10,2)
);

INSERT INTO hotels (name, status, total_price) VALUES
('Hotel A','COMPLETED',3500000),('Hotel A','COMPLETED',4000000),
('Hotel A','COMPLETED',3200000),('Hotel A','COMPLETED',3100000),
('Hotel A','COMPLETED',3300000),('Hotel A','COMPLETED',3600000),
('Hotel A','COMPLETED',3400000),('Hotel A','COMPLETED',3700000),
('Hotel A','COMPLETED',3800000),('Hotel A','COMPLETED',3900000),
('Hotel A','COMPLETED',3600000),('Hotel A','COMPLETED',3700000),
('Hotel A','COMPLETED',3800000),('Hotel A','COMPLETED',3900000),
('Hotel A','COMPLETED',4000000),('Hotel A','COMPLETED',4100000),
('Hotel A','COMPLETED',4200000),('Hotel A','COMPLETED',4300000),
('Hotel A','COMPLETED',4400000),('Hotel A','COMPLETED',4500000),
('Hotel A','COMPLETED',3500000),('Hotel A','COMPLETED',3600000),
('Hotel A','COMPLETED',3700000),('Hotel A','COMPLETED',3800000),
('Hotel A','COMPLETED',3900000),('Hotel A','COMPLETED',4000000),
('Hotel A','COMPLETED',4100000),('Hotel A','COMPLETED',4200000),
('Hotel A','COMPLETED',4300000),('Hotel A','COMPLETED',4400000),
('Hotel A','COMPLETED',3500000),('Hotel A','COMPLETED',3600000),
('Hotel A','COMPLETED',3700000),('Hotel A','COMPLETED',3800000),
('Hotel A','COMPLETED',3900000),('Hotel A','COMPLETED',4000000),
('Hotel A','COMPLETED',4100000),('Hotel A','COMPLETED',4200000),
('Hotel A','COMPLETED',4300000),('Hotel A','COMPLETED',4400000),
('Hotel A','COMPLETED',3500000),('Hotel A','COMPLETED',3600000),
('Hotel A','COMPLETED',3700000),('Hotel A','COMPLETED',3800000),
('Hotel A','COMPLETED',3900000),('Hotel A','COMPLETED',3600000),
('Hotel A','COMPLETED',3700000),('Hotel A','COMPLETED',3800000),
('Hotel A','COMPLETED',3900000),('Hotel A','COMPLETED',4000000),
('Hotel A','CANCELLED',1000000), ('Hotel A','CANCELLED',1500000),
('Hotel A','CANCELLED',2000000), ('Hotel A','CANCELLED',1000000),
('Hotel A','CANCELLED',1500000),
('Hotel B','COMPLETED',2000000),('Hotel B','COMPLETED',2500000),
('Hotel B','COMPLETED',2800000),('Hotel B','COMPLETED',2700000),
('Hotel B','COMPLETED',2600000),
('Hotel C','COMPLETED',4000000),('Hotel C','COMPLETED',4200000),
('Hotel C','COMPLETED',4100000),
('Hotel C','CANCELLED',1000000),
('Hotel D','COMPLETED',5000000),('Hotel D','COMPLETED',4800000),
('Hotel D','COMPLETED',4700000),('Hotel D','COMPLETED',4600000),
('Hotel D','COMPLETED',4500000);


SELECT * FROM hotels;
SELECT name, AVG(total_price) as average_price, COUNT(name) as total_orders FROM hotels
WHERE status <> 'CANCELLED'
GROUP BY name
HAVING average_price >= 3000000 AND total_orders >= 50;