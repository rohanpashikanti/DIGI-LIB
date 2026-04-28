CREATE DATABASE library_db;
USE library_db;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    JoinDate DATE
);

CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(150),
    Author VARCHAR(100),
    Category VARCHAR(50)
);

CREATE TABLE IssuedBooks (
    IssueID INT PRIMARY KEY,
    StudentID INT,
    BookID INT,
    IssueDate DATE,
    ReturnDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

INSERT INTO Students VALUES
(1, 'Srija', 'srija@gmail.com', '2022-01-10'),
(2, 'Harshith', 'harshith@gmail.com', '2021-06-15'),
(3, 'Sreemai', 'sreemai@gmail.com', '2019-03-20'),
(4, 'Srinitha', 'srinitha@gmail.com', '2023-02-11');

INSERT INTO Books VALUES
(101, 'Java Basics', 'James Gosling', 'Education'),
(102, 'Data Science 101', 'Andrew Ng', 'Science'),
(103, 'History of India', 'Romila Thapar', 'History'),
(104, 'Harry Potter', 'J.K. Rowling', 'Fiction'),
(105, 'Physics Fundamentals', 'Resnick Halliday', 'Science');

INSERT INTO IssuedBooks VALUES
(1, 1, 101, '2026-03-01', NULL),
(2, 2, 104, '2026-04-01', '2026-04-10'),
(3, 3, 103, '2026-03-15', NULL),
(4, 1, 105, '2026-04-05', NULL),
(5, 4, 102, '2026-04-10', '2026-04-15');

SELECT * FROM Students;
SELECT * FROM Books;
SELECT * FROM IssuedBooks;

SELECT 
    s.Name,
    b.Title,
    ib.IssueDate,
    DATEDIFF(CURDATE(), ib.IssueDate) AS DaysPassed
FROM IssuedBooks ib
JOIN Students s ON ib.StudentID = s.StudentID
JOIN Books b ON ib.BookID = b.BookID
WHERE ib.ReturnDate IS NULL
AND DATEDIFF(CURDATE(), ib.IssueDate) > 14;

SELECT 
    s.Name,
    b.Title,
    ib.IssueDate,
    DATEDIFF(CURDATE(), ib.IssueDate) - 14 AS OverdueDays,
    (DATEDIFF(CURDATE(), ib.IssueDate) - 14) * 5 AS Penalty
FROM IssuedBooks ib
JOIN Students s ON ib.StudentID = s.StudentID
JOIN Books b ON ib.BookID = b.BookID
WHERE ib.ReturnDate IS NULL
AND DATEDIFF(CURDATE(), ib.IssueDate) > 14;

SELECT 
    b.Category,
    COUNT(*) AS TotalBorrows
FROM IssuedBooks ib
JOIN Books b ON ib.BookID = b.BookID
GROUP BY b.Category
ORDER BY TotalBorrows DESC;

DELETE FROM Students
WHERE StudentID NOT IN (
    SELECT DISTINCT StudentID 
    FROM IssuedBooks
    WHERE IssueDate >= DATE_SUB(CURDATE(), INTERVAL 3 YEAR)
);