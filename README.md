# BiblioTech SQL Project — Week 3

## Overview
This project was created as part of a SQL bootcamp (Week 3).

The database simulates a library management system called **BiblioTech**, including books, authors, users, categories, and loan transactions.

---

## Skills Demonstrated
- Relational database design
- One-to-many and many-to-many relationships
- Foreign key constraints
- Data integrity rules (ON DELETE RESTRICT / SET NULL / CASCADE)
- Transaction handling (COMMIT / ROLLBACK)
- Business logic implementation in SQL
- Data validation using CHECK constraints
- Query building for reporting

---

## SQL Concepts Used
- CREATE DATABASE / TABLE
- INSERT INTO
- UPDATE
- DELETE
- SELECT
- WHERE
- GROUP BY
- ORDER BY
- JOIN
- Foreign Keys
- CHECK constraints
- ENUM types
- Transactions (START TRANSACTION, COMMIT, ROLLBACK)
- Variables (@)
- Aggregations (SUM, COUNT, AVG, DATEDIFF)

---

## Project Structure
- Database: `library`
- Tables:
  - `categories`
  - `authors`
  - `books`
  - `users`
  - `loans`
  - `book_authors` (junction table for N:M relationships)

---

## Business Logic Covered
- Book categorization system
- Author–book relationships (including multiple authors per book)
- User membership system (basic, premium, vip)
- Loan tracking system
- Stock control for borrowed books
- Fine calculation for late returns
- Data validation rules (year, price, stock, return dates)

---

## Referential Integrity Rules
- `ON DELETE SET NULL` → categories → books
- `ON DELETE RESTRICT` → users & books in loans
- `ON DELETE CASCADE` → book_authors relationships

---

## Reports Included
- Active loans report (overdue detection)
- Top borrowed books report
- Total fines per user
- Technology books with authors breakdown

---

## Data Validation Tests
- CHECK constraint for publication year (1450–2100)
- CHECK constraint for price (> 0)
- CHECK constraint for stock (>= 0)
- CHECK constraint for fine (>= 0)
- CHECK constraint for return date logic

---

## Student
Mariangela Luna