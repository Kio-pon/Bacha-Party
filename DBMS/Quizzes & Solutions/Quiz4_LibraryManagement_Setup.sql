/*
QUIZ 4 - DATABASE SYSTEMS
Library Management System
SQL Server (T-SQL) setup script

Run this entire script in a new query window in SQL Server Management Studio.
It creates and populates database Quiz4_LibraryDB.
*/

IF DB_ID(N'Quiz4_LibraryDB') IS NOT NULL
BEGIN
    ALTER DATABASE Quiz4_LibraryDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE Quiz4_LibraryDB;
END;
GO

CREATE DATABASE Quiz4_LibraryDB;
GO
USE Quiz4_LibraryDB;
GO

CREATE TABLE Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName NVARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE Publishers (
    PublisherID INT IDENTITY(1,1) PRIMARY KEY,
    PublisherName NVARCHAR(100) NOT NULL UNIQUE,
    City NVARCHAR(60) NOT NULL
);

CREATE TABLE Authors (
    AuthorID INT IDENTITY(1,1) PRIMARY KEY,
    AuthorName NVARCHAR(100) NOT NULL,
    Country NVARCHAR(60) NOT NULL
);

CREATE TABLE Books (
    BookID INT IDENTITY(1,1) PRIMARY KEY,
    ISBN VARCHAR(20) NOT NULL UNIQUE,
    Title NVARCHAR(150) NOT NULL,
    CategoryID INT NOT NULL,
    PublisherID INT NOT NULL,
    PublishYear INT NOT NULL,
    CopiesOwned INT NOT NULL CHECK (CopiesOwned >= 0),
    CONSTRAINT FK_Books_Categories FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID),
    CONSTRAINT FK_Books_Publishers FOREIGN KEY (PublisherID) REFERENCES Publishers(PublisherID)
);

CREATE TABLE BookAuthors (
    BookID INT NOT NULL,
    AuthorID INT NOT NULL,
    CONSTRAINT PK_BookAuthors PRIMARY KEY (BookID, AuthorID),
    CONSTRAINT FK_BookAuthors_Books FOREIGN KEY (BookID) REFERENCES Books(BookID),
    CONSTRAINT FK_BookAuthors_Authors FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
);

CREATE TABLE Members (
    MemberID INT IDENTITY(1,1) PRIMARY KEY,
    MemberName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(120) NOT NULL UNIQUE,
    MembershipType NVARCHAR(20) NOT NULL CHECK (MembershipType IN ('Student','Faculty','Public')),
    JoinDate DATE NOT NULL,
    City NVARCHAR(60) NOT NULL
);

CREATE TABLE Loans (
    LoanID INT IDENTITY(1,1) PRIMARY KEY,
    BookID INT NOT NULL,
    MemberID INT NOT NULL,
    IssueDate DATE NOT NULL,
    DueDate DATE NOT NULL,
    ReturnDate DATE NULL,
    FineAmount DECIMAL(8,2) NOT NULL DEFAULT 0 CHECK (FineAmount >= 0),
    LoanStatus NVARCHAR(20) NOT NULL CHECK (LoanStatus IN ('Returned','Active','Overdue')),
    CONSTRAINT FK_Loans_Books FOREIGN KEY (BookID) REFERENCES Books(BookID),
    CONSTRAINT FK_Loans_Members FOREIGN KEY (MemberID) REFERENCES Members(MemberID)
);
GO

INSERT INTO Categories (CategoryName) VALUES
(N'Computer Science'), (N'Fiction'), (N'Business'),
(N'Science'), (N'History'), (N'Art');

INSERT INTO Publishers (PublisherName, City) VALUES
(N'Pearson',N'London'), (N'O''Reilly Media',N'Sebastopol'),
(N'Penguin Random House',N'New York'), (N'HarperCollins',N'New York'),
(N'Academic Press',N'London');

INSERT INTO Authors (AuthorName, Country) VALUES
(N'Andrew Tanenbaum',N'Netherlands'),
(N'Abraham Silberschatz',N'USA'),
(N'Robert Martin',N'USA'),
(N'J.K. Rowling',N'United Kingdom'),
(N'George Orwell',N'United Kingdom'),
(N'Peter Drucker',N'Austria'),
(N'Stephen Hawking',N'United Kingdom'),
(N'Yuval Noah Harari',N'Israel'),
(N'Martin Kleppmann',N'United Kingdom');

-- Category IDs: 1 Computer Science, 2 Fiction, 3 Business,
-- 4 Science, 5 History, 6 Art
-- Publisher IDs: 1 Pearson, 2 O'Reilly, 3 Penguin, 4 HarperCollins, 5 Academic
INSERT INTO Books (ISBN,Title,CategoryID,PublisherID,PublishYear,CopiesOwned) VALUES
('9780131103627',N'The C Programming Language',1,1,1988,5),
('9780136597238',N'Operating System Concepts',1,1,2018,4),
('9780132350884',N'Clean Code',1,1,2008,6),
('9781491903995',N'Designing Data-Intensive Applications',1,2,2017,3),
('9780596007126',N'Head First Design Patterns',1,2,2004,4),
('9780747532743',N'Harry Potter and the Philosopher''s Stone',2,3,1997,8),
('9780451524935',N'1984',2,3,1949,7),
('9780060850524',N'Brave New World',2,4,1932,5),
('9780062457714',N'The Lean Startup',3,4,2011,4),
('9780066620992',N'The Effective Executive',3,4,1967,3),
('9780465050659',N'A Brief History of Time',4,3,1988,5),
('9780553380163',N'Cosmos',4,5,1980,4),
('9780062316097',N'Sapiens',5,3,2011,6),
('9780143127741',N'Homo Deus',5,3,2015,3),
('9780500238893',N'The Story of Art',6,5,1995,2),
('9780134494166',N'Introduction to Algorithms',1,1,2009,2),
('9780201633610',N'Design Patterns',1,1,1994,3),
('9780140283334',N'Animal Farm',2,3,1945,6),
('9780735211292',N'Atomic Habits',3,4,2018,4),
('9780128041856',N'Database System Concepts',1,5,2019,5),
('9780134757599',N'Computer Networks',1,1,2021,3),
('9780500238894',N'Introduction to Painting',6,5,2020,2),
('9780500238895',N'Art Through the Ages',6,5,2016,4);

INSERT INTO BookAuthors (BookID,AuthorID) VALUES
(1,1),(2,2),(3,3),(4,9),(5,3),
(6,4),(7,5),(8,5),(9,6),(10,6),
(11,7),(12,7),(13,8),(14,8),(15,8),
(16,2),(17,3),(18,5),(19,6),(20,2),(21,1),(22,9),(23,8);

INSERT INTO Members (MemberName,Email,MembershipType,JoinDate,City) VALUES
(N'Ayesha Khan','ayesha.khan@uni.edu','Student','2023-09-01',N'Karachi'),
(N'Bilal Ahmed','bilal.ahmed@uni.edu','Student','2023-09-03',N'Karachi'),
(N'Sara Ali','sara.ali@uni.edu','Faculty','2022-01-15',N'Lahore'),
(N'Usman Raza','usman.raza@uni.edu','Student','2024-01-10',N'Karachi'),
(N'Hina Malik','hina.malik@uni.edu','Public','2021-06-20',N'Hyderabad'),
(N'Omar Farooq','omar.farooq@uni.edu','Faculty','2020-08-12',N'Islamabad'),
(N'Mahnoor Shah','mahnoor.shah@uni.edu','Student','2024-02-01',N'Lahore'),
(N'Zain Iqbal','zain.iqbal@uni.edu','Public','2022-11-11',N'Karachi'),
(N'Noor Hassan','noor.hassan@uni.edu','Student','2023-03-05',N'Islamabad'),
(N'Daniyal Sheikh','daniyal.sheikh@uni.edu','Public','2024-04-18',N'Lahore'),
(N'Mariam Siddiqui','mariam.siddiqui@uni.edu','Faculty','2021-02-22',N'Karachi');

-- 32 loans: includes multiple loans per member/book, active and overdue loans,
-- zero-fine returned loans, and members/books with no loan history.
INSERT INTO Loans (BookID,MemberID,IssueDate,DueDate,ReturnDate,FineAmount,LoanStatus) VALUES
(1,1,'2025-01-03','2025-01-17','2025-01-15',0,'Returned'),
(2,1,'2025-02-01','2025-02-15','2025-02-20',50,'Returned'),
(3,1,'2025-03-02','2025-03-16','2025-03-16',0,'Returned'),
(4,2,'2025-01-05','2025-01-19','2025-01-25',60,'Returned'),
(5,2,'2025-02-10','2025-02-24',NULL,0,'Active'),
(6,2,'2025-03-01','2025-03-15','2025-03-14',0,'Returned'),
(7,3,'2025-01-08','2025-01-22','2025-01-22',0,'Returned'),
(8,3,'2025-02-12','2025-02-26','2025-03-05',90,'Returned'),
(9,3,'2025-03-10','2025-03-24',NULL,0,'Overdue'),
(10,3,'2025-04-01','2025-04-15','2025-04-20',40,'Returned'),
(11,4,'2025-01-12','2025-01-26','2025-01-24',0,'Returned'),
(12,4,'2025-02-14','2025-02-28',NULL,0,'Active'),
(13,4,'2025-03-18','2025-04-01','2025-04-10',90,'Returned'),
(14,5,'2025-01-20','2025-02-03','2025-02-03',0,'Returned'),
(15,5,'2025-02-22','2025-03-08','2025-03-18',100,'Returned'),
(16,5,'2025-03-25','2025-04-08',NULL,0,'Overdue'),
(17,6,'2025-01-25','2025-02-08','2025-02-06',0,'Returned'),
(18,6,'2025-02-27','2025-03-13','2025-03-20',70,'Returned'),
(19,6,'2025-03-30','2025-04-13','2025-04-13',0,'Returned'),
(20,6,'2025-04-15','2025-04-29',NULL,0,'Active'),
(1,7,'2025-01-02','2025-01-16','2025-01-16',0,'Returned'),
(2,7,'2025-02-04','2025-02-18','2025-02-25',70,'Returned'),
(3,7,'2025-03-06','2025-03-20','2025-03-19',0,'Returned'),
(6,8,'2025-01-11','2025-01-25','2025-01-30',50,'Returned'),
(7,8,'2025-02-13','2025-02-27',NULL,0,'Overdue'),
(9,8,'2025-03-17','2025-03-31','2025-03-31',0,'Returned'),
(11,9,'2025-01-14','2025-01-28','2025-02-02',50,'Returned'),
(12,9,'2025-02-16','2025-03-02','2025-03-01',0,'Returned'),
(13,9,'2025-03-20','2025-04-03',NULL,0,'Active'),
(4,10,'2025-01-18','2025-02-01','2025-02-10',90,'Returned'),
(5,10,'2025-02-20','2025-03-06','2025-03-06',0,'Returned'),
(8,10,'2025-03-22','2025-04-05','2025-04-12',70,'Returned');
GO

-- Sanity checks: expected base row counts
SELECT 'Categories' AS TableName, COUNT(*) AS RowCount FROM Categories
UNION ALL SELECT 'Publishers', COUNT(*) FROM Publishers
UNION ALL SELECT 'Authors', COUNT(*) FROM Authors
UNION ALL SELECT 'Books', COUNT(*) FROM Books
UNION ALL SELECT 'BookAuthors', COUNT(*) FROM BookAuthors
UNION ALL SELECT 'Members', COUNT(*) FROM Members
UNION ALL SELECT 'Loans', COUNT(*) FROM Loans;
GO
