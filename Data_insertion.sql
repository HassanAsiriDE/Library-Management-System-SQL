-- ============================================================================
-- Extended Bulk Data Insertion Queries for Library Management System
-- ============================================================================

INSERT INTO Categories (CategoryName) VALUES 
('Software Engineering'),
('Database Systems'),
('Artificial Intelligence & ML'),
('Cybersecurity & Networking'),
('Data Science & Analytics'),
('Web & Mobile Development'),
('Cloud Computing & DevOps'),
('Fiction & Literature'),
('Business & Management'),
('History & Philosophy');

INSERT INTO Members (Name, Email, Phone, MembershipType) VALUES 
('Ahmed Al-Mansoor', 'ahmed.m@example.com', '+966501234567', 'Premium'),
('Sara Al-Otaibi', 'sara.o@example.com', '+966502345678', 'Basic'),
('Fahad Al-Zahrani', 'fahad.z@example.com', '+966503456789', 'VIP'),
('Mona Al-Shehri', 'mona.s@example.com', '+966504567890', 'Basic'),
('Omar Al-Ghamdi', 'omar.g@example.com', '+966505678901', 'Premium'),
('Khaled Al-Subaie', 'khaled.s@example.com', '+966506789012', 'Basic'),
('Reem Al-Qahtani', 'reem.q@example.com', '+966507890123', 'VIP'),
('Youssef Al-Harthi', 'youssef.h@example.com', '+966508901234', 'Basic'),
('Lulwa Al-Mutairi', 'lulwa.m@example.com', '+966509012345', 'Premium'),
('Hassan Al-Maliki', 'hassan.m@example.com', '+966500123456', 'Basic');

INSERT INTO Employees (Name, Position, Salary) VALUES 
('Khaled Al-Harbi', 'Head Librarian', 13500.00),
('Noura Al-Dossary', 'Assistant Librarian', 8800.00),
('Tariq Al-Amri', 'Archive Specialist', 9200.00),
('Fatimah Al-Sayed', 'IT Support Specialist', 10500.00),
('Bader Al-Shammari', 'Operations Officer', 8000.00);

INSERT INTO Books (Title, Author, Genre, PublishedYear, CategoryID, Status) VALUES 
('Clean Code', 'Robert C. Martin', 'Software Architecture', '2008-08-01', 1, 'Available'),
('Database System Concepts', 'Abraham Silberschatz', 'Relational Databases', '2019-01-01', 2, 'Borrowed'),
('Artificial Intelligence: A Modern Approach', 'Stuart Russell', 'Machine Learning', '2020-04-01', 3, 'Available'),
('The Art of Invisibility', 'Kevin Mitnick', 'Security', '2017-02-01', 4, 'Borrowed'),
('Designing Data-Intensive Applications', 'Martin Kleppmann', 'Distributed Systems', '2017-03-01', 2, 'Available'),
('Python Data Science Handbook', 'Jake VanderPlas', 'Data Analytics', '2016-12-01', 5, 'Borrowed'),
('Learning React', 'Alex Banks', 'Frontend Development', '2020-06-01', 6, 'Available'),
('Kubernetes Up & Running', 'Kelsey Hightower', 'DevOps & Containers', '2019-09-01', 7, 'Borrowed'),
('The Hobbit', 'J.R.R. Tolkien', 'High Fantasy', '1937-09-21', 8, 'Available'),
('The Personal MBA', 'Josh Kaufman', 'Business Strategy', '2010-12-01', 9, 'Available'),
('Sapiens: A Brief History of Humankind', 'Yuval Noah Harari', 'World History', '2014-09-01', 10, 'Borrowed'),
('Introduction to Algorithms', 'Thomas H. Cormen', 'Computer Science', '2009-07-01', 1, 'Available');

INSERT INTO Loans (MemberID, BookID, LoanDate, ReturnDate) VALUES 
(1, 2, '2026-08-15', NULL),
(2, 4, '2026-08-20', NULL),
(6, 6, '2026-08-22', NULL),
(8, 8, '2026-08-25', NULL),
(10, 11, '2026-08-27', NULL),
(3, 1, '2026-07-01', '2026-07-12'),
(4, 5, '2026-06-15', '2026-06-28'),
(5, 3, '2026-05-10', '2026-05-20'),
(7, 9, '2026-07-10', '2026-07-24'),
(9, 10, '2026-06-01', '2026-06-14'),
(1, 12, '2026-04-05', '2026-04-18');

INSERT INTO Payments (LoanID, Amount, PaymentMethod) VALUES 
(1, 15.00, 'Credit Card'),
(2, 20.00, 'Mada'),
(3, 25.00, 'Apple Pay'),
(4, 15.00, 'Credit Card'),
(5, 10.00, 'Mada'),
(6, 30.00, 'Cash'),
(7, 15.00, 'Apple Pay');

INSERT INTO Fines (LoanID, FineAmount) VALUES 
(1, 12.50),
(2, 5.00),
(3, 8.00);