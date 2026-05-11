-- tạo database 
CREATE DATABASE movie;
USE movie;

-- tạo bảng MOVIE
CREATE TABLE movies(
	movie_id VARCHAR(5) PRIMARY KEY,
    title VARCHAR(100) UNIQUE NOT NULL,
    duration INT NOT NULL,
    category VARCHAR(50) NOT NULL
);


-- -- tạo bảng SHOWTIME
CREATE TABLE showtimes(
	show_id VARCHAR(5) PRIMARY KEY,
    movie_id VARCHAR(5) NOT NULL,
    room_name VARCHAR(50) NOT NULL,
    start_time DATETIME NOT NULL,
    ticket_price DECIMAL(10,2) CHECK(ticket_price > 0) NOT NULL,
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

-- tạo bảng customer
CREATE TABLE customers(
	customer_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL
);

CREATE TABLE tickets(
	ticket_id INT AUTO_INCREMENT PRIMARY KEY,
    show_id VARCHAR(5) NOT NULL ,
    customer_id VARCHAR(5) NOT NULL ,
    seat_number VARCHAR(10) NOT NULL,
    status VARCHAR(20) CHECK( status = 'Booked' or status = 'Cancelled'),
    FOREIGN KEY (show_id) REFERENCES showtimes(show_id),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

ALTER TABLE tickets
MODIFY COLUMN show_id VARCHAR(5) UNIQUE NOT NULL;

ALTER TABLE tickets
MODIFY COLUMN seat_number VARCHAR(10) UNIQUE NOT NULL;

INSERT INTO movies
VALUES ('M01','Avartar 2', 190, 'Hành động'),
('M02','Joker', 120, 'Tâm lý'),
('M03','Toy Story 4 ', 100, 'Hoạt hình'),
('M04','Interstellar', 169, 'Khoa học ');

INSERT INTO showtimes
VALUES ('S01', 'M01', 'Cinema 01', '2025-10-01 19:00:00', 120000),
('S02', 'M02', 'Cinema 02', '2025-10-01 20:00:00', 90000),
('S03', 'M03', 'Cinema 01', '2025-10-02 09:00:00', 80000),
('S04', 'M04', 'Cinema 03', '2025-10-02 14:00:00', 150000),
('S05', 'M04', 'Cinema 05', '2025-10-02 12:00:00', 150000);

INSERT INTO customers
VALUES ('C01', ' Nguyễn Văn AN' , 'an.nv@gmail.com' , 0911111111),
('C02', ' Nguyễn Thị Mai' , 'mai.nt@gmail.com' , 0922222222),
('C03', ' Trần Quang Hải ' , 'hai.tq@gmail.com' , 0933333333);

INSERT INTO tickets
VALUES ( 1, 'S01', 'C01', 'A01', 'Booked'),
( 2, 'S02', 'C02', 'B05', 'Booked'),
( 3, 'S03', 'C03', 'A02', 'Cancelled'),
( 4, 'S04', 'C01', 'C10', 'Booked'),
( 5, 'S05', 'C02', 'D01', 'Booked');
-- cập nhập giá tiền
UPDATE showtimes
SET ticket_price = ticket_price * 1.1
WHERE  show_id = 'S01';

SET SQL_SAFE_UPDATES = 0;
-- cập nhập thông tin khách hàng
UPDATE customers
SET  phone = '0988888888'
WHERE full_name = ' Nguyễn Văn AN';
-- xóa dữ liệu cancelled
DELETE FROM tickets
WHERE status ='Cancelled';
SET SQL_SAFE_UPDATES = 1;

-- phân 2
-- phim thời lượng hơn 120
select * From movies
WHERE duration > 120;
-- lấy full_name, email khách tên mai 
select full_name, email from customers 
WHERE full_name LIKE '%Mai';

-- hiển thị danh sách các suất chiếu 
select show_id, room_name, start_time from showtimes
ORDER BY start_time DESC;
 -- lấy ra 3 vé cao nhất 

select ticket_price from showtimes
ORDER BY ticket_price DESC LIMIT 3;

-- hiển thị title duration từ bảng movie 
select title, duration from movies LIMIT 2 OFFSET 1;


-- phần 3
select t.ticket_id, f.full_name , t.title , s.seat_number 
from ticket t

JOIN customers c ON t.customer_id = c.customer_id
JOIN movies m ON m.movie_id = s.movie_id