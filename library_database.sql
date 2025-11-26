
CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;



-- Authors Table
CREATE TABLE Authors (
    AuthorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    UNIQUE (FirstName, LastName)
);

-- Books Table
CREATE TABLE Books (
    BookID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(100) NOT NULL,
    ISBN VARCHAR(20) UNIQUE NOT NULL,
    PublishedYear YEAR,
    CopiesAvailable INT DEFAULT 1 NOT NULL
);

-- BookAuthors Table (Many-to-Many: Books <-> Authors)
CREATE TABLE BookAuthors (
    BookID INT NOT NULL,
    AuthorID INT NOT NULL,
    PRIMARY KEY (BookID, AuthorID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE CASCADE,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID) ON DELETE CASCADE
);

-- Members Table
CREATE TABLE Members (
    MemberID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(20)
);

-- Loans Table (One-to-Many: Members -> Loans)
CREATE TABLE Loans (
    LoanID INT AUTO_INCREMENT PRIMARY KEY,
    MemberID INT NOT NULL,
    BookID INT NOT NULL,
    LoanDate DATE NOT NULL,
    ReturnDate DATE,
    FOREIGN KEY (MemberID) REFERENCES Members(MemberID) ON DELETE CASCADE,
    FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE CASCADE
);

-- Categories Table
CREATE TABLE Categories (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(50) UNIQUE NOT NULL
);

-- BookCategories Table (Many-to-Many: Books <-> Categories)
CREATE TABLE BookCategories (
    BookID INT NOT NULL,
    CategoryID INT NOT NULL,
    PRIMARY KEY (BookID, CategoryID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE CASCADE,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID) ON DELETE CASCADE
);

-- 3️⃣ Sample Data (Optional)

-- Authors
INSERT INTO Authors (FirstName, LastName) VALUES
('George', 'Orwell'),
('J.K.', 'Rowling'),
('Jane', 'Austen');

-- Books
INSERT INTO Books (Title, ISBN, PublishedYear, CopiesAvailable) VALUES
('1984', '9780451524935', 1949, 3),
('Harry Potter and the Sorcerer''s Stone', '9780590353427', 1997, 5),
('Pride and Prejudice', '9780141199078', 1813, 2);

-- BookAuthors
INSERT INTO BookAuthors (BookID, AuthorID) VALUES
(1, 1),
(2, 2),
(3, 3);

-- Members
INSERT INTO Members (FirstName, LastName, Email, Phone) VALUES
('John', 'Doe', 'john.doe@example.com', '555-1234'),
('Jane', 'Smith', 'jane.smith@example.com', '555-5678');

-- Categories
INSERT INTO Categories (CategoryName) VALUES
('Fiction'),
('Science Fiction'),
('Fantasy'),
('Romance');

-- BookCategories
INSERT INTO BookCategories (BookID, CategoryID) VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 3),
(3, 1),
(3, 4);

-- Loans
INSERT INTO Loans (MemberID, BookID, LoanDate, ReturnDate) VALUES
(1, 1, '2025-11-01', NULL),
(2, 2, '2025-11-05', '2025-11-12');
