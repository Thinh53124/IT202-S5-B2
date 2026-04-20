CREATE DATABASE b2s5;
USE b2s5;
-- DROP DATABASE b2s5;

CREATE TABLE Restaurants (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    address VARCHAR(255),
    created_at DATE DEFAULT (CURRENT_DATE())
);

INSERT INTO Restaurants (name, address, created_at) VALUES
('Quán Bún Bò Huế A', 'Hà Nội', '2026-04-15'),
('Nhà Hàng Lẩu Thái B', 'Hà Nội', '2026-04-16'),
('Quán Nướng BBQ C', 'Hà Nội', '2026-04-17'),
('Quán Phở D', 'Hà Nội', '2026-04-18'),
('Nhà Hàng Hải Sản E', 'Hà Nội', '2026-04-19'),
('Quán Cơm Văn Phòng F', 'Hà Nội', '2026-04-20'),
('Quán Trà Sữa G', 'Hà Nội', '2025-01-01'),
('Quán Bánh Mì H', 'Hà Nội', '2020-09-25'),
('Nhà Hàng Nhật I', 'Hà Nội', '2026-01-22'),
('Quán Ăn Vặt J', 'Hà Nội', '2025-07-18');

SELECT name, created_at FROM Restaurants
WHERE created_at <= CURRENT_DATE()
ORDER BY created_at DESC
LIMIT 5;

/*
 lỗ hổng kiến trúc khi sử dụng LIMIT mà không đi kèm với mệnh đề neo giữ thứ tự 
 là chỉ hiển thị theo limit và hiển thị ngẫu nhiên miễn là đúng điều kiện 
*/