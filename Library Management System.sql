CREATE DATABASE LibraryDB;
USE LibraryDB;
CREATE TABLE Books(
    BookID INT PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Quantity INT
);
INSERT INTO Books VALUES
(101,'Java Programming','James Gosling',5),
(102,'Python Basics','Guido van Rossum',3),
(103,'SQL Guide','John Smith',4);
SELECT * FROM Books;
CREATE TABLE Members(
    MemberID INT PRIMARY KEY,
    MemberName VARCHAR(50),
    Phone VARCHAR(15)
);
INSERT INTO Members VALUES
(1,'Swathi','9876543210'),
(2,'Ravi','9123456789');
SELECT * FROM Members;
CREATE TABLE IssueBook(
    IssueID INT PRIMARY KEY,
    BookID INT,
    MemberID INT,
    IssueDate DATE,
    FOREIGN KEY(BookID) REFERENCES Books(BookID),
    FOREIGN KEY(MemberID) REFERENCES Members(MemberID)
);
INSERT INTO IssueBook
VALUES(1,101,1,CURDATE());
UPDATE Books
SET Quantity = Quantity - 1
WHERE BookID = 101;
SELECT * FROM Books;
SELECT * FROM IssueBook;
CREATE TABLE ReturnBook(
    ReturnID INT PRIMARY KEY,
    BookID INT,
    MemberID INT,
    ReturnDate DATE
);
INSERT INTO ReturnBook
VALUES(1,101,1,CURDATE());
UPDATE Books
SET Quantity = Quantity + 1
WHERE BookID = 101;
SELECT
M.MemberName,
B.Title,
I.IssueDate
FROM IssueBook I
JOIN Members M
ON I.MemberID=M.MemberID
JOIN Books B
ON I.BookID=B.BookID;
SELECT *
FROM Books
WHERE Title='Java Programming';
SELECT COUNT(*) AS TotalBooks
FROM Books;
SELECT *
FROM Books
WHERE Quantity > 0;