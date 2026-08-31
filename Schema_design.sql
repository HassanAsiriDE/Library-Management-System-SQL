-- ============================================================================
-- Database Schema Definition for Library Management System
-- ============================================================================

-- 1. Members Table
-- Stores customer/member demographic details and membership subscription details.
CREATE TABLE Members (
    MemberID INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(30) NOT NULL,
    JoinDate DATE NOT NULL DEFAULT(GETDATE()),
    MemberShipType VARCHAR(50) NOT NULL DEFAULT('Basic')
);

-- 2. Employees Table
-- Stores staff information, position/role, compensation, and hire date.
CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY IDENTITY(1,1),
    Name VARCHAR(100) NOT NULL,
    Position VARCHAR(100) NOT NULL,
    Salary DECIMAL(10, 2) NOT NULL,
    HireDate DATE NOT NULL DEFAULT(GETDATE())
);

-- 3. Categories Table
-- Lookup/Master table holding book genres and classifications.
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY IDENTITY(1,1),
    CategoryName VARCHAR(100) NOT NULL
);

-- 4. Books Table
-- Contains book inventory. Foreign key links each book to a specific category.
CREATE TABLE Books (
    BookID INT PRIMARY KEY IDENTITY(1,1),
    Title VARCHAR(100) NOT NULL,
    Author VARCHAR(100) NOT NULL,
    Genre VARCHAR(100) NOT NULL,
    PublishedYear DATE NOT NULL,
    CategoryID INT NOT NULL,
    Status VARCHAR(70) NOT NULL,
    FOREIGN KEY(CategoryID) REFERENCES Categories(CategoryID)
);

-- 5. Loans Table
-- Active circulation record connecting members to borrowed books.
-- Automatically calculates DueDate as 14 days after LoanDate.
CREATE TABLE Loans (
    LoanID INT PRIMARY KEY IDENTITY(1,1),
    MemberID INT NOT NULL,
    BookID INT NOT NULL,
    LoanDate DATE NOT NULL DEFAULT(GETDATE()),
    DueDate AS DATEADD(DAY,14,LoanDate),
    ReturnDate DATE NULL,
    FOREIGN KEY(MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY(BookID) REFERENCES Books(BookID)
);

-- 6. Payments Table
-- Financial transaction records linked directly to specific loan sessions.
CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY IDENTITY(1,1),
    LoanID INT NOT NULL,
    PaymentDate DATE NOT NULL DEFAULT(GETDATE()),
    Amount DECIMAL(10, 2) NOT NULL,
    PaymentMethod VARCHAR(100) NOT NULL,
    FOREIGN KEY(LoanID) REFERENCES Loans(LoanID)
);

-- 7. Fines Table
-- Records penalty fee charges incurred on overdue loans.
CREATE TABLE Fines (
    FineID INT PRIMARY KEY IDENTITY(1,1),
    LoanID INT NOT NULL,
    FineAmount DECIMAL(10, 2) NOT NULL,
    FineDate DATE NOT NULL DEFAULT(GETDATE()),
    FOREIGN KEY(LoanID) REFERENCES Loans(LoanID)
);

-- 8. Loan History Table (Archive Table)
-- Historical log for completed loan transactions after a book has been returned.
CREATE TABLE LoanHistory (
    HistoryID INT PRIMARY KEY IDENTITY(1,1),
    MemberID INT NOT NULL,
    BookID INT NOT NULL,
    LoanDate DATE NOT NULL DEFAULT(GETDATE()),
    ReturnDate DATE NOT NULL,
    FOREIGN KEY(MemberID) REFERENCES Members(MemberID),
    FOREIGN KEY(BookID) REFERENCES Books(BookID)
);

-- ============================================================================
-- Automated Trigger Definition for Archiving Completed Loans
-- ============================================================================

-- Trigger: trg_ArchiveCompletedLoan
-- Description: Automatically fires when ReturnDate is updated in the Loans table.
-- Action: Transfers the completed transaction to LoanHistory and purges it from Loans.
GO
CREATE TRIGGER trg_ArchiveCompletedLoan
ON Loans
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    -- Check if ReturnDate was populated during the UPDATE operation
    IF UPDATE(ReturnDate)
    BEGIN
        -- Step 1: Insert completed loan details into LoanHistory table
        INSERT INTO LoanHistory (MemberID, BookID, LoanDate, ReturnDate)
        SELECT MemberID, BookID, LoanDate, ReturnDate
        FROM inserted
        WHERE ReturnDate IS NOT NULL;

        -- Step 2: Remove the completed record from active Loans table
        DELETE FROM Loans
        WHERE LoanID IN (
            SELECT LoanID 
            FROM inserted 
            WHERE ReturnDate IS NOT NULL
        );
    END
END;
GO