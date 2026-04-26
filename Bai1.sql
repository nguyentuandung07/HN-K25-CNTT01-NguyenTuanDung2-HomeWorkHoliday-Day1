CREATE TABLE customers (
    id INT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    phone VARCHAR(20) UNIQUE NOT NULL,
    address VARCHAR(255),
    customer_type VARCHAR(10) CHECK (customer_type IN ('Normal', 'VIP'))
);

CREATE TABLE products (
    id INT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100),
    price DECIMAL(10, 2) NOT NULL CHECK (price >= 0),
    stock INT NOT NULL CHECK (stock >= 0)
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE DEFAULT CURRENT_DATE,
    status VARCHAR(15) CHECK (status IN ('completed', 'cancelled')),
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

CREATE TABLE order_details (
    id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT NOT NULL CHECK (quantity > 0),
    total_price DECIMAL(15, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (id, full_name, phone, address, customer_type) VALUES
(1, 'Nguyễn Văn A', '0901234567', 'Hà Nội', 'VIP'),
(2, 'Lê Thị B', '0902345678', 'TP.HCM', 'Normal'),
(3, 'Trần Văn C', '0903456789', 'Đà Nẵng', 'VIP'),
(4, 'Phạm Thị D', '0904567890', 'Huế', 'Normal'),
(5, 'Hoàng Văn E', '0905678901', 'Cần Thơ', 'Normal'),
(6, 'Vũ Thị F', '0906789012', 'Hải Phòng', 'Normal'),
(7, 'Đặng Văn G', '0907890123', 'Quảng Ninh', 'Normal');

INSERT INTO products (id, product_name, category, price, stock) VALUES
(1, 'Laptop Dell XPS', 'Điện tử', 1500.00, 50),
(2, 'Chuột Logitech', 'Điện tử', 25.00, 100),
(3, 'Áo thun Cotton', 'Thời trang', 15.00, 200),
(4, 'Quần Jeans Xanh', 'Thời trang', 40.00, 150),
(5, 'Máy Pha Cà Phê', 'Gia dụng', 200.00, 10),
(6, 'Lò Nướng 2 Ngăn', 'Gia dụng', 30.00, 0),
(7, 'Bàn Phím Cơ', 'Điện tử', 80.00, 45),
(8, 'Giày Nike Sneakers', 'Thời trang', 120.00, 30),
(9, 'Nồi Chiên Không Dầu', 'Gia dụng', 90.00, 15),
(10, 'Ổ Cứng SSD 1TB', 'Điện tử', 110.00, 60);

INSERT INTO orders (id, customer_id, order_date, status) VALUES
(1, 1, '2024-04-20', 'completed'),
(2, 2, '2024-04-21', 'completed'),
(3, 3, '2024-04-22', 'cancelled'),
(4, 4, '2024-04-23', 'completed'),
(5, 1, '2024-04-24', 'completed');

INSERT INTO order_details (id, order_id, product_id, quantity, total_price) VALUES
(1, 1, 1, 1, 1500.00),
(2, 1, 2, 2, 50.00),
(3, 1, 7, 1, 80.00),
(4, 2, 3, 2, 30.00),
(5, 2, 4, 1, 40.00),
(6, 3, 5, 1, 200.00),
(7, 4, 8, 3, 360.00),
(8, 5, 9, 1, 90.00),
(9, 5, 10, 2, 220.00),
(10, 4, 1, 1, 1500.00),
(11, 2, 8, 1, 120.00),
(12, 1, 10, 1, 110.00);

UPDATE products
SET stock = stock - 5
WHERE id = 1;
