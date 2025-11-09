-- Tạo bảng Product
CREATE TABLE Product (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    category VARCHAR(50),
    price NUMERIC(10,2),
    stock INT
);

-- 1. Thêm 5 sản phẩm vào bảng
INSERT INTO Product (name, category, price, stock) VALUES
('iPhone 14', 'Điện tử', 25000000, 10),
('Laptop Asus', 'Điện tử', 18000000, 5),
('Tai nghe Sony', 'Điện tử', 2500000, 20),
('Bàn làm việc', 'Nội thất', 3500000, 8),
('Ghế văn phòng', 'Nội thất', 1500000, 15);

-- 2. Hiển thị danh sách toàn bộ sản phẩm
SELECT * FROM Product;

-- 3. Hiển thị 3 sản phẩm có giá cao nhất
SELECT * FROM Product
ORDER BY price DESC
LIMIT 3;

-- 4. Hiển thị các sản phẩm thuộc danh mục "Điện tử" có giá nhỏ hơn 10,000,000
SELECT * FROM Product
WHERE category = 'Điện tử' AND price < 10000000;

-- 5. Sắp xếp sản phẩm theo số lượng tồn kho tăng dần
SELECT * FROM Product
ORDER BY stock ASC;
