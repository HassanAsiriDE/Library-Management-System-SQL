# 📚 Library Management System & Relational Database Architecture

## 📌 Project Overview
A comprehensive relational database design built using **Microsoft SQL Server (T-SQL)**. This project demonstrates foundational data engineering practices including normalized schema modeling, integrity constraints, automated workflows, transaction management, indexing optimization, and analytical querying.

---

## 🏗️ Database Architecture & Key Features

* **Schema Design & Constraints (DDL):** Structured core entities (`Books`, `Members`, `Loans`, `Payments`, `Employees`, `Categories`) with enforced Foreign Key relationships, `NOT NULL` constraints, and primary identity keys.
* **Database Automation (Triggers):** Configured `AFTER UPDATE` triggers on loan transactions to automatically transfer non-active borrowing activities into a structured historical archiving system (`LoanHistory`).
* **Performance Tuning (Indexing):** Applied non-clustered index strategies (`IX_Loans_MemberID`, `IX_Loans_ReturnDate`) on high-cardinality search attributes to enhance execution performance and reduce scan overhead.
* **Safe Data Mutation (Stored Procedures):** Developed encapsulated procedural routines (`sp_AddNewLoan`) for controlled data entry operations.
* **Data Integrity & ACID Transactions:** Built robust execution blocks with `BEGIN TRY...CATCH`, `ROLLBACK TRANSACTION`, and state flags (`@@TRANCOUNT`) to secure payment logging and maintain transactional consistency.
* **Analytical Reporting:** Formulated T-SQL queries leveraging Window Functions (`ROW_NUMBER() OVER (PARTITION BY ...)`), aggregated grouping, set union logic (`UNION ALL`), and conditional conditional logic for operational insights.

---

## 📁 Repository Structure

* `01_schema_design.sql`: Relational tables creation, Primary/Foreign keys, and Trigger logic.
* `02_advanced_objects.sql`: Non-clustered Indexes, Stored Procedures, and ACID Transaction routines.
* `03_data_insertion.sql`: Mock dataset initialization for books, members, and transactions.
* `04_analytical_queries.sql`: Analytical aggregations, CTEs, Window Functions, and business reports.

---

## 🛠️ Tech Stack & Tools
* **Database Engine:** Microsoft SQL Server (SSMS)
* **Language:** T-SQL (Transact-SQL)
* **Domain Focus:** Relational Database Design, Data Integrity, Indexing & Query Tuning