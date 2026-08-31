-- ============================================================================
-- Advanced Database Objects & Optimization Scripts
-- ============================================================================

-- 1. Indexing for Performance Tuning
IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_Loans_MemberID' AND object_id = OBJECT_ID('Loans'))
BEGIN
    CREATE INDEX IX_Loans_MemberID ON Loans (MemberID);
END;

IF NOT EXISTS (SELECT * FROM sys.indexes WHERE name = 'IX_Loans_ReturnDate' AND object_id = OBJECT_ID('Loans'))
BEGIN
    CREATE INDEX IX_Loans_ReturnDate ON Loans (ReturnDate);
END;
GO

-- 2. Stored Procedure for Safe Data Insertion
CREATE OR ALTER PROCEDURE sp_AddNewLoan
    @MemberID INT,
    @BookID INT,
    @LoanDate DATE
AS
BEGIN
    SET NOCOUNT ON;
    
    INSERT INTO Loans (MemberID, BookID, LoanDate, ReturnDate)
    VALUES (@MemberID, @BookID, @LoanDate, NULL);
END;
GO

-- 3. Insert Test Active Loan
INSERT INTO Loans (MemberID, BookID, LoanDate)
VALUES (1, 1, GETDATE());
GO

-- 4. Transaction Management for Data Integrity
BEGIN TRANSACTION;
BEGIN TRY
    DECLARE @ActiveLoanID INT;
    SELECT TOP 1 @ActiveLoanID = LoanID FROM Loans WHERE ReturnDate IS NULL ORDER BY LoanID DESC;

    INSERT INTO Payments (LoanID, Amount, PaymentDate, PaymentMethod)
    VALUES (@ActiveLoanID, 15.50, GETDATE(), 'Credit Card');

    COMMIT TRANSACTION;
    PRINT 'Payment processed successfully.';
END TRY
BEGIN CATCH
    IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
    PRINT 'Error Message: ' + ERROR_MESSAGE();
END CATCH;
GO