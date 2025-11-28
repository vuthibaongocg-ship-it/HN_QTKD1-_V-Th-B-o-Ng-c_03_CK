-- PHẦN 1:  THIẾT KẾ VÀ KHỞI TẠO CSDL --
-- Câu 1: Tạo CSDL và các bảng --
CREATE DATABASE Sales_DB;
USE Sales_DB;

-- Tạo bảng Customers 
CREATE TABLE Customers(
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL ,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15),
    address VARCHAR(255)
);

-- Tạo bảng Products
CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) CHECK (price > 0),
    category VARCHAR(50)
);

-- Tạo bảng Orders
CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);
-- Câu 2: Thêm dữ liệu -- 
-- Thêm dữ liệu vào bảng Customers
INSERT INTO Customers (customer_name, email, phone, address) VALUES
	('Nguyen Van An', 'an.nguyen@email.com', '0901111111', 'Ha Noi'),
	('Tran Thi Binh', 'binh.tran@email.com', '0902222222', 'TP HCM'),
	('Le Van Cuong', 'cuong.le@email.com', '0903333333', 'Da Nang'),
	('Pham Thi Dung', 'dung.pham@email.com', '0904444444', 'Ha Noi'),
	('Hoang Van Em', 'em.hoang@email.com', '0905555555', 'Can Tho'),
	('Do Thi Hoa', 'hoa.do@email.com', '0906666666', 'Hai Phong'),
	('Vu Van Giang', 'giang.vu@email.com', '0907777777', 'TP HCM'),
	('Bui Thi Hang', 'hang.bui@email.com', '0908888888', 'Ha Noi'),
	('Ngo Van Hung', 'hung.ngo@email.com', '0909999999', 'Thanh Hoa'),
	('Trinh Thi Khoi', 'khoi.trinh@email.com', '0910000000', 'Nghe An');

-- Thêm dữ liệu vào bảng Products
INSERT INTO Products (product_name, price, category) VALUES
	('Laptop Dell XPS', 25000000, 'Dien Tu'),
	('iPhone 15 Pro', 30000000, 'Dien Tu'),
	('Ao Thun Nam', 200000, 'Thoi Trang'),
	('Giay The Thao', 1500000, 'Thoi Trang'),
	('Tu Lanh Samsung', 12000000, 'Dien Lanh'),
	('May Giat LG', 9000000, 'Dien Lanh'),
	('Ban Phim Co', 1500000, 'Phu Kien'),
	('Chuot Khong Day', 500000, 'Phu Kien'),
	('Noi Com Dien', 800000, 'Gia Dung'),
	('Tai Nghe Bluetooth', 2500000, 'Phu Kien');

-- Thêm dữ liệu vào bảng Orders
INSERT INTO Orders (customer_id, product_id, quantity, order_date) VALUES
	(1, 1, 1, '2024-01-10'),
	(2, 1, 2, '2024-01-11'),
	(3, 5, 3, '2024-01-12'),
	(4, 2, 4, '2024-01-13'),
	(5, 1, 5, '2024-01-14'),
	(6, 1, 6, '2024-01-15'),
	(7, 3, 7, '2024-01-16'),
	(8, 10, 10, '2024-01-17'),
	(9, 2, 9, '2024-01-18'),
	(10, 4, 10, '2024-01-19');

-- PHẦN 2: THAO TÁC DỮ LIỆU (DML) --
-- Câu 3: Cập nhật dữ liệu --
-- Cập nhật giá iPhone 15 Pro thành 32000000
UPDATE Products
SET price = 32000000
WHERE product_name = 'iPhone 15 Pro';

-- Cập nhật số lượng đơn hàng của khách hàng có customer_id = 1 thành 2
UPDATE Orders
SET quantity = 2
WHERE customer_id = 1;

-- Câu 4: Cập nhật dưc liệu --
-- Xóa các đơn hàng có số lượng = 10
DELETE FROM Orders
WHERE quantity = 10;

-- Xóa sản phẩm "Chuot Khong Day"
DELETE FROM Products
WHERE product_name = 'Chuot Khong Day';

-- PHẦN 3:TRUY VẤN DỮ LIỆU --
-- Câu 5: Truy vấn dữ liệu cơ bản --
-- Lấy ra danh sách khách hàng sống tại địa chỉ (address) là "TP HCM".
SELECT * FROM Customers 
WHERE address ='TP HCM';

-- Lấy ra danh sách các sản phẩm thuộc danh mục (category) là "Dien Tu".
SELECT * FROM Products 
WHERE category = 'Dien Tu';

-- Lấy ra các sản phẩm có giá (price) lớn hơn 10,000,000.
SELECT * FROM Products
WHERE price > 10000000;

-- Tìm kiếm các khách hàng có tên chứa chữ "Dung".
SELECT * FROM Customers 
WHERE Customer_name LIKE '%Dung%';

-- Lấy ra 5 đơn hàng được đặt gần đây nhất
SELECT * FROM Orders 
ORDER BY Order_date DESC 
LIMIT 5;

-- Câu 6: Truy vấn nhiều bảng --
-- Danh sách khách hàng, sản phẩm, số lượng, ngày đặt
SELECT c.customer_name, p.product_name, o.quantity, o.order_date
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Products p ON o.product_id = p.product_id;

-- Sản phẩm và giá tiền mà "Nguyen Van An" đã đặt
SELECT p.product_name, p.price
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Products p ON o.product_id = p.product_id
WHERE c.customer_name = 'Nguyen Van An';

-- Tên khách hàng và tổng tiền đơn hàng
SELECT c.customer_name, (o.quantity * p.price) AS TotalAmount
FROM Orders o
JOIN Customers c ON o.customer_id = c.customer_id
JOIN Products p ON o.product_id = p.product_id;

-- Sản phẩm chưa có ai đặt
SELECT p.product_name
FROM Products p
LEFT JOIN Orders o ON p.product_id = o.product_id
WHERE o.product_id IS NULL;

-- Câu 7: Truy vấn gom nhóm --
-- Thống kê số lượng khách hàng theo tỉnh/thành phố
SELECT address, COUNT(Customer_id) AS SoLuongKhachHang
FROM Customers
GROUP BY address;

-- Thống kê số lượng sản phẩm theo danh mục
SELECT category, COUNT(Product_id) AS SoLuongSanPham
FROM Products
GROUP BY category;

-- Tỉnh/thành phố có từ 2 khách hàng trở lên
SELECT address, COUNT(Customer_id) AS SoLuongKhachHang
FROM Customers
GROUP BY address
HAVING COUNT(Customer_id) >= 2;

-- Câu 8: Truy vấn lồng --
-- Sản phẩm có giá cao nhất
SELECT product_name, price
FROM Products
WHERE price = (SELECT MAX(price) FROM Products);

-- Khách hàng không mua sản phẩm nào
SELECT c.customer_name
FROM Customers c
WHERE c.customer_id NOT IN (SELECT customer_id FROM Orders);



