-- ============================================================================
-- Analytical Queries for Library Management System
-- ============================================================================

-- Query 1: Active Loan Details
SELECT 
    M.Name,
    B.Title,
    L.LoanDate,
    L.ReturnDate
FROM Members AS M
LEFT JOIN Loans AS L ON M.MemberID = L.MemberID
LEFT JOIN Books AS B ON L.BookID = B.BookID
WHERE L.ReturnDate IS NULL;

-- Query 2: Book Aggregation by Category
SELECT 
    C.CategoryName,
    COUNT(B.BookID) AS [Total Books]
FROM Categories AS C
LEFT JOIN Books AS B ON C.CategoryID = B.CategoryID
GROUP BY C.CategoryName;

-- Query 3: Employee Compensation Ranking
SELECT 
    Name,
    Position,
    Salary,
    ROW_NUMBER() OVER(ORDER BY Salary DESC) AS EmployeeRank
FROM Employees;

-- Query 4: Consolidated Loan Dataset
SELECT 
    MemberID,
    BookID,
    LoanDate,
    ReturnDate
FROM Loans
UNION ALL
SELECT 
    MemberID,
    BookID,
    LoanDate,
    ReturnDate
FROM LoanHistory;

-- Query 5: Aggregate Total Payments Per Member
SELECT 
    M.Name AS [Customer Name],
    M.MembershipType,
    SUM(P.Amount) AS [Total]
FROM Members AS M
LEFT JOIN Loans AS L ON M.MemberID = L.MemberID
LEFT JOIN Payments AS P ON P.LoanID = L.LoanID
GROUP BY M.Name, M.MembershipType;

-- Query 6: Top Borrowed Authors
SELECT 
    B.Author,
    COUNT(L.LoanID) AS [Total Loans]
FROM Books AS B
LEFT JOIN Loans AS L ON B.BookID = L.BookID
GROUP BY B.Author
ORDER BY [Total Loans] DESC;

-- Query 7: Unpaid Fines Statistics
SELECT 
    SUM(F.FineAmount) AS [Total Fines Amount],
    COUNT(F.FineID) AS [Fines Count]
FROM Loans AS L
LEFT JOIN Fines AS F ON L.LoanID = F.LoanID
WHERE L.ReturnDate IS NULL;