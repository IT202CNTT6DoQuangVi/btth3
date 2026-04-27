CREATE DATABASE book_worm;
USE book_worm;

CREATE TABLE authors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    birth_year INT NOT NULL,
    nationality VARCHAR(100)
);

CREATE TABLE books (
    id INT AUTO_INCREMENT PRIMARY KEY,
    book_name VARCHAR(200) NOT NULL,
    category VARCHAR(100) NOT NULL,
    author_id INT NOT NULL UNIQUE,
    price DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT NOT NULL,
    
    CONSTRAINT FOREIGN KEY (author_id) REFERENCES authors(id)
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(150) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    registration_date DATE DEFAULT (CURRENT_DATE)
);


INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Agatha Christie', 1890, 'Anh'),
('Dale Carnegie', 1888, 'Mỹ');




INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Mắt biếc', 'Văn học', 1, 90000, 1990),
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 1, 85000, 2008),
('Tôi thấy hoa vàng trên cỏ xanh', 'Văn học', 1, 95000, 2010),
('Án mạng trên chuyến tàu tốc hành phương Đông', 'Trinh thám', 2, 120000, 1934),
('Vụ án bí ẩn ở Styles', 'Trinh thám', 2, 110000, 1920),
('Án mạng tại nhà mục sư', 'Trinh thám', 2, 115000, 1930),
('Đắc nhân tâm', 'Kỹ năng', 3, 100000, 1936),
('Quẳng gánh lo đi và vui sống', 'Kỹ năng', 3, 105000, 1948);





INSERT INTO customers (full_name, email, phone) VALUES
('Nguyễn Văn A', 'a@gmail.com', '0900000001'),
('Trần Thị B', 'b@gmail.com', '0900000002'),
('Lê Văn C', 'c@gmail.com', '0900000003'),
('Phạm Thị D', 'd@gmail.com', '0900000004'),
('Hoàng Văn E', 'e@gmail.com', '0900000005');

SELECT * FROM books WHERE category = 'Trinh thám' AND price < 100000;


SELECT * FROM customers WHERE email LIKE '%@gmail.com';

SELECT * FROM books b1 WHERE ( SELECT COUNT(*) FROM books b2 WHERE b2.price > b1.price ) < 3;



UPDATE books SET price = price * 0.9 WHERE publish_year < 2020;