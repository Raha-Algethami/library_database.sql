-- 1. Create MEMBER Table
CREATE TABLE MEMBER (
    MemberID INT PRIMARY KEY,
    MemberName VARCHAR(100) NOT NULL,
    Department VARCHAR(50),
    JoinYear INT
);

-- 2. Create PUBLISHER Table
CREATE TABLE PUBLISHER (
    PublisherID INT PRIMARY KEY,
    PublisherName VARCHAR(100) NOT NULL,
    City VARCHAR(50)
);

-- 3. Create BOOK Table
CREATE TABLE BOOK (
    BookID INT PRIMARY KEY,
    BookTitle VARCHAR(150) NOT NULL,
    Category VARCHAR(50),
    Price DECIMAL(10, 2),
    PublisherID INT,
    FOREIGN KEY (PublisherID) REFERENCES PUBLISHER(PublisherID)
);

-- 4. Create BORROWING Table
CREATE TABLE BORROWING (
    MemberID INT,
    BookID INT,
    BorrowDate DATE,
    ReturnDate DATE,
    PRIMARY KEY (MemberID, BookID, BorrowDate),
    FOREIGN KEY (MemberID) REFERENCES MEMBER(MemberID),
    FOREIGN KEY (BookID) REFERENCES BOOK(BookID)
);

-- ============================================================================
-- Insert Sample Data
-- ============================================================================

-- Populate MEMBER Table
INSERT INTO MEMBER (MemberID, MemberName, Department, JoinYear) VALUES
(101, 'Sara Ahmed', 'IT', 2022),
(102, 'Reem Ali', 'CS', 2023),
(103, 'Noor Khalid', 'IT', 2021),
(104, 'Huda Salem', 'IS', 2024),
(105, 'Amal Hassan', 'CS', 2022),
(106, 'Maha Omar', 'IT', 2023),
(107, 'Lina Fahad', 'IS', 2024),
(108, 'Dana Saad', 'CS', 2021);

-- Populate PUBLISHER Table
INSERT INTO PUBLISHER (PublisherID, PublisherName, City) VALUES
(1, 'Pearson', 'London'),
(2, 'McGraw Hill', 'New York'),
(3, 'Springer', 'Berlin'),
(4, 'OReilly', 'California');

-- Populate BOOK Table
INSERT INTO BOOK (BookID, BookTitle, Category, Price, PublisherID) VALUES
(201, 'Database Systems', 'Database', 250, 1),
(202, 'Python Programming', 'Programming', 180, 4),
(203, 'Computer Networks', 'Networking', 220, 2),
(204, 'Data Science Basics', 'Data Science', 300, 3),
(205, 'SQL Fundamentals', 'Database', 150, 1),
(206, 'Cybersecurity Essentials', 'Security', 280, 3),
(207, 'Java Programming', 'Programming', 200, 4),
(208, 'Advanced Databases', 'Database', 350, 2),
(209, 'Network Security', 'Security', 240, 3),
(210, 'Introduction to AI', 'AI', 320, 1);

-- Populate BORROWING Table
INSERT INTO BORROWING (MemberID, BookID, BorrowDate, ReturnDate) VALUES
(101, 201, '2026-10-01', '2026-10-10'),
(101, 205, '2026-10-12', NULL),
(102, 202, '2026-10-03', '2026-10-15'),
(103, 204, '2026-10-05', NULL),
(103, 206, '2026-10-08', '2026-10-20'),
(104, 203, '2026-10-10', '2026-10-22'),
(105, 207, '2026-10-11', NULL),
(105, 208, '2026-10-15', '2026-10-25'),
(106, 201, '2026-10-16', NULL),
(107, 209, '2026-10-18', '2026-10-28'),
(108, 210, '2026-10-20', NULL),
(102, 205, '2026-10-22', '2026-10-30');

-- ============================================================================
-- Analytical Queries
-- ============================================================================

-- Q1: Retrieve all borrowing records showing the member name, book title, and borrow date
SELECT MEMBER.MemberName, BOOK.BookTitle, BORROWING.BorrowDate
FROM MEMBER, BOOK, BORROWING
WHERE MEMBER.MemberID = BORROWING.MemberID
  AND BOOK.BookID = BORROWING.BookID;

-- Q2: List all books in the 'Database' category along with their publisher name and price
SELECT BOOK.BookTitle, PUBLISHER.PublisherName, BOOK.Price
FROM PUBLISHER, BOOK
WHERE PUBLISHER.PublisherID = BOOK.PublisherID
  AND BOOK.Category = 'Database';

-- Q3: Find all currently unreturned books (where ReturnDate is NULL)
SELECT MemberID, BookID, BorrowDate
FROM BORROWING
WHERE ReturnDate IS NULL;

-- Q4: Retrieve books priced between 200 and 300 (inclusive)
SELECT BookTitle, Category, Price
FROM BOOK
WHERE Price BETWEEN 200 AND 300;

-- Q5: Count the total number of books available in each category
SELECT Category, COUNT(*) AS TotalBooks
FROM BOOK
GROUP BY Category;

-- Q6: Identify categories that contain more than two books
SELECT Category, COUNT(*) AS TotalBooks
FROM BOOK
GROUP BY Category
HAVING COUNT(*) > 2;
