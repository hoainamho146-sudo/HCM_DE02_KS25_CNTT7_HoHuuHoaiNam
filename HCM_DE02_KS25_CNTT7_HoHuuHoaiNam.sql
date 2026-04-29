CREATE DATABASE LibraryManagement;

USE LibraryManagement;

CREATE TABLE book (
    bookId INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(255) NOT NULL,
    namXuatBan INT,
    quantity INT DEFAULT 0
);

CREATE TABLE reader (
    readerId INT AUTO_INCREMENT PRIMARY KEY,
    fullName VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    phone VARCHAR(20),
    dateOfBirth DATE
);

CREATE TABLE borrowCard (
    cardId VARCHAR(10) PRIMARY KEY,
    borrowDate DATE,
    returnDate DATE,
    readerId INT,
    FOREIGN KEY (readerId) REFERENCES reader(readerId)
);

CREATE TABLE borrowDetail (
    cardId VARCHAR(10),
    bookId INT,
    status VARCHAR(10),
    fee DECIMAL(10,2),
    PRIMARY KEY (cardId, bookId),
    FOREIGN KEY (cardId) REFERENCES borrowCard(cardId),
    FOREIGN KEY (bookId) REFERENCES book(bookId)
);

ALTER TABLE reader
ADD address VARCHAR(255);

ALTER TABLE book
RENAME COLUMN namXuatBan TO namPhatHanh;

DROP TABLE borrowDetail;
DROP TABLE borrowCard;

INSERT INTO book (title, author, namPhatHanh, quantity)
VALUES
('Lập trình SQL căn bản','Nguyễn Văn A',2020,10),
('Dế Mèn phiêu lưu ký','Nguyễn Nhật Ánh',2018,5),
('Tôi thấy hoa vàng trên cỏ xanh','Nguyễn Nhật Ánh',2016,7),
('Martin Eden','Jack London',2015,8),
('White Fang','Jack London',2021,6);

INSERT INTO reader (fullName, email, phone, dateOfBirth, address)
VALUES
('Nguyễn Văn A','a@gmail.com','0901','2000-01-01','HCM'),
('Trần Thị B',NULL,'0902','2001-02-02','HN'),
('Lê Văn C','c@gmail.com','0903','2002-03-03','DN'),
('Phạm Thị D','d@gmail.com','0904','2003-04-04','HCM'),
('Hoàng Văn E','e@gmail.com','0905','2004-05-05','CT');

INSERT INTO borrowCard
VALUES
('PM001','2026-04-01','2026-04-10',1),
('PM002','2026-04-05','2026-04-15',2),
('PM003','2026-03-01','2026-03-10',3),
('PM004','2026-04-10','2026-04-20',4),
('PM005','2026-05-01','2026-05-10',5);

INSERT INTO borrowDetail
VALUES
('PM001',1,'Mới',10000),
('PM001',2,'Cũ',5000),
('PM002',3,'Mới',8000),
('PM003',4,'Cũ',6000),
('PM004',5,'Mới',9000);

SET SQL_SAFE_UPDATES = 0;

UPDATE book
SET quantity = quantity + 5
WHERE author = 'Nguyễn Nhật Ánh';

SET SQL_SAFE_UPDATES = 1;

DELETE FROM reader
WHERE email IS NULL;

SELECT *
FROM book
WHERE namPhatHanh BETWEEN 2015 AND 2023;

SELECT fullName, borrowCard.cardId
FROM reader, borrowCard
WHERE reader.readerId = borrowCard.readerId AND MONTH(borrowDate) = 4 AND YEAR(borrowDate) = 2026;
  
SELECT title
FROM book, borrowDetail
WHERE book.bookId = borrowDetail.bookId AND borrowDetail.cardId = 'PM001';

SELECT fullName, phone
FROM reader, borrowCard, borrowDetail, book
WHERE reader.readerId = borrowCard.readerId AND borrowCard.cardId = borrowDetail.cardId AND borrowDetail.bookId = book.bookId AND book.title = 'Lập trình SQL căn bản';

SELECT borrowCard.cardId, title, status
FROM borrowCard, borrowDetail, book
WHERE borrowCard.cardId = borrowDetail.cardId AND borrowDetail.bookId = book.bookId AND book.author = 'Jack London';