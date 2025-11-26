

# Library Management System Database

## Overview

This project demonstrates the design and implementation of a **relational database** for a Library Management System using **MySQL**. The database captures key entities, their relationships, and constraints to manage books, authors, members, categories, and loans efficiently.

---

## Features

* **Well-structured tables** for all entities:

  * `Books`
  * `Authors`
  * `Members`
  * `Categories`
  * `Loans`
* **Relationship management**:

  * One-to-Many: Members → Loans
  * One-to-Many: Books → Loans
  * Many-to-Many: Books ↔ Authors
  * Many-to-Many: Books ↔ Categories
* **Data integrity**:

  * Primary Keys and Foreign Keys
  * Unique constraints on ISBN, author names, and member emails
  * NOT NULL constraints for essential fields
* **Normalized design**:

  * 1NF: Atomic values in each column
  * 2NF: No partial dependencies
  * 3NF: No transitive dependencies

---

## Database Schema

### Tables and Relationships

1. **Authors**

   * Stores author information
   * `AuthorID` (Primary Key)

2. **Books**

   * Stores book information
   * `BookID` (Primary Key)
   * Unique ISBN for each book

3. **BookAuthors**

   * Many-to-Many relationship between `Books` and `Authors`
   * Composite Primary Key: `(BookID, AuthorID)`

4. **Members**

   * Stores library members
   * `MemberID` (Primary Key)
   * Unique email per member

5. **Loans**

   * Tracks which member borrowed which book and when
   * `LoanID` (Primary Key)
   * Foreign Keys: `MemberID` and `BookID`

6. **Categories**

   * Stores book categories
   * `CategoryID` (Primary Key)

7. **BookCategories**

   * Many-to-Many relationship between `Books` and `Categories`
   * Composite Primary Key: `(BookID, CategoryID)`

---

## Installation and Setup

1. **Download the SQL file**:

   * `library_database.sql`

2. **Run the SQL script** in MySQL Workbench or your preferred SQL environment:

   ```sql
   source /path/to/library_database.sql;
   ```

3. The script will:

   * Create the database `LibraryDB`
   * Create all tables with proper constraints
   * Insert sample data for testing

---

## Sample Queries

* List all books along with their authors:

```sql
SELECT b.Title, a.FirstName, a.LastName
FROM Books b
JOIN BookAuthors ba ON b.BookID = ba.BookID
JOIN Authors a ON ba.AuthorID = a.AuthorID;
```

* List all loans for a member:

```sql
SELECT m.FirstName, m.LastName, b.Title, l.LoanDate, l.ReturnDate
FROM Loans l
JOIN Members m ON l.MemberID = m.MemberID
JOIN Books b ON l.BookID = b.BookID
WHERE m.Email = 'john.doe@example.com';
```

* List books in a specific category:

```sql
SELECT b.Title, c.CategoryName
FROM Books b
JOIN BookCategories bc ON b.BookID = bc.BookID
JOIN Categories c ON bc.CategoryID = c.CategoryID
WHERE c.CategoryName = 'Science Fiction';
```

---

