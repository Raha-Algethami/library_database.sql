# Library Database Management System

A relational SQL database project that models library members, publishers, book inventory, and borrowing transactions, complete with sample datasets and analytical queries.

## How to use

1. Clone or download this repository
2. Open `library_database.sql` in any MySQL-compatible environment (such as OneCompiler or MySQL Workbench)
3. Execute the full script to create the tables, populate the sample records, and run the queries

The script runs sequentially from schema creation (`CREATE TABLE`) to data insertion (`INSERT INTO`) and outputs the query results for `Q1` through `Q6`.

## Features

- **[Normalized schema]**: organizes data across four linked tables (`MEMBER`, `PUBLISHER`, `BOOK`, and `BORROWING`) using primary and foreign key constraints
- **[Multi-table joins]**: connects members, books, and publishers to retrieve complete borrowing and catalog details
- **[Status & range filtering]**: tracks unreturned books using `IS NULL` checks and filters catalog pricing with `BETWEEN`
- **[Category aggregation]**: summarizes book inventory per category using `GROUP BY`, `COUNT(*)`, and `HAVING` clauses

## Programming Language

- SQL (MySQL)

## Development Tools

- OneCompiler
- GitHub

## Project Structure

```text
Library-Database-Management/
├── library_database.sql
└── README.md
```

## Example

`Q1 Output (Member Borrowing Records):`

```text
MemberName   | BookTitle                | BorrowDate
-------------|--------------------------|-----------
Sara Ahmed   | Database Systems         | 2026-10-01
Sara Ahmed   | SQL Fundamentals         | 2026-10-12
Reem Ali     | Python Programming       | 2026-10-03
```

## Author

**Raha Nasser Al-Gethami**
**Computer engineering student**
**Saudi Arabia**

Computer Engineering Student  
Taif University  
Saudi Arabia
