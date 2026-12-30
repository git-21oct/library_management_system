CREATE DATABASE LIBRARY_DB;
USE LIBRARY_DB;

CREATE TABLE Users(
 id INT AUTO_INCREMENT PRIMARY KEY,
 first_name VARCHAR(100) NOT NULL,
 last_name VARCHAR(100) NOT NULL,
 email VARCHAR(250) UNIQUE NOT NULL,
 contact_no VARCHAR(20),
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Books(
id INT AUTO_INCREMENT PRIMARY KEY,
title VARCHAR(200) NOT NULL,
isbn VARCHAR(20) UNIQUE NOT NULL,
author VARCHAR(100) NOT NULL,
published_year YEAR,
total_copies INT NOT NULL DEFAULT 1,
available_copies INT NOT NULL DEFAULT 1,
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE transactions(
id INT AUTO_INCREMENT PRIMARY KEY,
user_id INT NOT NULL,
book_id INT NOT NULL,
issued_on DATE NOT NULL DEFAULT (CURRENT_DATE),
return_date DATE NULL,
status ENUM('issued', 'returned', 'overdue') DEFAULT 'issued',
due_date DATE NOT NULL,
FOREIGN KEY (book_id) REFERENCES Books (id),
FOREIGN KEY (user_id) REFERENCES Users (id) 
);

-- add books
INSERT INTO Books (title,isbn,author,published_year,total_copies,available_copies,created_at)
VALUES ('The Alchemist', '9780062315007', 'Paulo Coelho', 1988, 50, 50, CURRENT_DATE),
('Atomic Habits', '9780735211292', 'James Clear', 2018, 25, 25, CURRENT_DATE),
('Clean Code', '9780132350884', 'Robert C. Martin', 2008, 15, 15, CURRENT_DATE),
('Ikigai', '9780143130727', 'Hector Garcia & Francesc Miralles', 2017, 30, 30, CURRENT_DATE),
('The Pragmatic Programmer', '9780135957059', 'Andrew Hunt', 2019, 10, 10, CURRENT_DATE),
('Five Point Someone', '9788129104601', 'Chetan Bhagat', 2004, 20, 20, CURRENT_DATE);

-- add users
INSERT INTO Users (first_name,last_name,email,contact_no,created_at)
VALUES ('Radhika','Singh','radhika@mail.com',9669201773,CURRENT_DATE),
('Aarti', 'Sharma', 'aarti.sharma@mail.com', '9811122334', CURRENT_DATE),
('Priya', 'Verma', 'priya.verma@mail.com', '9822233445', CURRENT_DATE),
('Rohan', 'Mehta', 'rohan.mehta@mail.com', '9833344556', CURRENT_DATE),
('Ananya', 'Gupta', 'ananya.gupta@mail.com', '9844455667', CURRENT_DATE);

-- issue a book
START TRANSACTION;


INSERT INTO transactions (user_id, book_id, issued_on, due_date,status)
VALUES (1, 1, CURRENT_DATE, DATE_ADD(CURRENT_DATE, INTERVAL 14 DAY),'issued');

UPDATE Books 
SET available_copies = available_copies - 1 
WHERE id = 1 AND available_copies > 0;

COMMIT;

-- return book
START TRANSACTION;

UPDATE transactions 
SET return_date = CURRENT_DATE, 
    status = 'returned' 
WHERE id = 1 AND return_date IS NULL;

UPDATE books 
SET available_copies = available_copies + 1 
WHERE id = (SELECT book_id FROM transactions WHERE id = 1);

COMMIT;

-- show tables
SELECT * FROM Users;
SELECT * FROM Books;
SELECT * FROM transactions;

-- overdue books
SELECT 
    t.id,
    CONCAT(u.first_name, ' ', u.last_name) AS User,
    u.email,
    b.title AS book_title,
    t.issued_on,
    t.due_date,
    CASE 
        WHEN t.due_date < CURRENT_DATE THEN DATEDIFF(CURRENT_DATE, t.due_date)
        ELSE 0 
    END AS days_overdue
FROM transactions t
JOIN users u ON t.user_id = u.id
JOIN books b ON t.book_id = b.id
WHERE t.return_date IS NULL
ORDER BY t.due_date ASC;

-- user history
SELECT 
CONCAT(u.first_name, ' ', u.last_name) AS User,
b.title,
b.author,
t.issued_on,
t.due_date,
t.return_date,
t.status
FROM transactions t
JOIN books b ON t.book_id = b.id
JOIN users u ON t.user_id = u.id
ORDER BY t.issued_on DESC;


