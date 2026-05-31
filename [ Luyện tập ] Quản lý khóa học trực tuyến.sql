CREATE TABLE course (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100),
    instructor VARCHAR(50),
    price NUMERIC(10, 2),
    duration INT
);

INSERT INTO course (title, instructor, price, duration)
VALUES
    ('SQL cơ bản cho người mới bắt đầu', 'Nguyễn Văn An', 800000, 20),
    ('Lập trình Python cơ bản', 'Trần Thị Mai', 1200000, 35),
    ('Khóa học Demo HTML CSS', 'Lê Quốc Cường', 300000, 10),
    ('Phân tích dữ liệu với SQL', 'Phạm Minh Anh', 1500000, 40),
    ('Java Backend từ cơ bản đến nâng cao', 'Đỗ Văn Huy', 2500000, 50),
    ('Thiết kế giao diện Web', 'Bùi Thị Lan', 600000, 25),
    ('SQL nâng cao và tối ưu truy vấn', 'Ngô Đức Nam', 1800000, 45);

UPDATE course
SET price = price * 1.15
WHERE duration > 30;

DELETE FROM course
WHERE title ILIKE '%Demo%';

SELECT id, title, instructor, price, duration
FROM course
WHERE title ILIKE '%SQL%';

SELECT id, title, instructor, price, duration
FROM course
WHERE price BETWEEN 500000 AND 2000000
ORDER BY price DESC
LIMIT 3;
