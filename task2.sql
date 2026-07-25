-- =====================================
-- Library Management System
-- Data Insertion and Handling NULLs
-- =====================================

-- Use Database
USE LibraryDB;


-- INSERT DATA INTO AUTHORS


INSERT INTO Authors (author_name, country)
VALUES
('J.K. Rowling', 'United Kingdom'),
('Chetan Bhagat', 'India'),
('George Orwell', 'United Kingdom'),
('Unknown Author', NULL);


-- INSERT DATA INTO BOOKS

INSERT INTO Books (title, category, price, author_id)
VALUES
('Harry Potter', 'Fantasy', 599.00, 1),
('Five Point Someone', 'Novel', 350.00, 2),
('1984', 'Dystopian', 450.00, 3),
('Database Basics', NULL, 300.00, 4);


-- INSERT DATA INTO MEMBERS


INSERT INTO Members (member_name, phone, email)
VALUES
('Rahul', '9876543210', 'rahul@gmail.com'),
('Sneha', '9123456780', 'sneha@gmail.com'),
('Arjun', NULL, 'arjun@gmail.com'),
('Priya', '9988776655', NULL);


-- INSERT DATA INTO LOANS


INSERT INTO Loans (book_id, member_id, issue_date, return_date)
VALUES
(1,1,'2026-07-01','2026-07-10'),
(2,2,'2026-07-05','2026-07-15'),
(3,3,'2026-07-10',NULL);


-- UPDATE EXAMPLES

-- Update member phone number

UPDATE Members
SET phone='9000011111'
WHERE member_id=3;

-- Update book category

UPDATE Books
SET category='Computer Science'
WHERE book_id=4;

-- Update return date after book is returned

UPDATE Loans
SET return_date='2026-07-20'
WHERE loan_id=3;

-- DELETE EXAMPLES


-- Delete a member

DELETE FROM Members
WHERE member_id=4;

-- Delete a book

DELETE FROM Books
WHERE book_id=4;

-- VERIFY DATA

SELECT * FROM Authors;

SELECT * FROM Books;

SELECT * FROM Members;

SELECT * FROM Loans;