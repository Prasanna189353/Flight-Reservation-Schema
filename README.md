#FULL NAME: PRASANNAKUMAR S H
#INTERN ID:CIS1073


# Flight Reservation System – SQL Project

## Project Overview
The Flight Reservation System is a relational database project developed using **PostgreSQL**. It manages flight details, passenger information, bookings, airport information, and payment transactions.

The project demonstrates practical SQL skills, database design, table relationships, data manipulation, and querying techniques.

## Technologies Used
- Database: PostgreSQL
- Database Management Tool: pgAdmin 4
- Query Language: SQL
- Version Control: Git and GitHub

## Database Tables

The project consists of five main tables:

| Table Name | Description |
|---|---|
| `passengers` | Stores passenger personal information. |
| `airports` | Stores airport codes, names, cities, and countries. |
| `flights` | Stores flight schedules, fares, and seat availability. |
| `bookings` | Stores passenger flight booking details. |
| `payments` | Stores payment transactions and payment status. |

## SQL Concepts Covered

- Database and table creation
- Primary Key and Foreign Key constraints
- NOT NULL, UNIQUE, and CHECK constraints
- INSERT, SELECT, and WHERE statements
- AND, OR, IN, BETWEEN, and LIKE operators
- ORDER BY and DISTINCT
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN
- Multiple table JOINs

## Project Structure

```text
Flight-Reservation-System/
│
├── 01_create_tables.sql
├── 02_insert_records.sql
├── 03_basic_queries.sql
├── 04_joins.sql
└── README.md
```

## How to Run the Project

1. Install PostgreSQL and pgAdmin 4.
2. Create a database named `flight_reservation_db_v2`.
3. Open the SQL scripts in pgAdmin Query Tool.
4. Execute `01_create_tables.sql` to create the database tables.
5. Execute `02_insert_records.sql` to insert sample data.
6. Execute `03_basic_queries.sql` to practice basic SQL operations.
7. Execute `04_joins.sql` to perform JOIN operations.

## Learning Objectives

- Understand relational database concepts.
- Work with multiple related tables.
- Retrieve and analyze data using SQL queries.
- Understand relationships using primary and foreign keys.
- Practice SQL JOIN operations using a real-world scenario.

## Author

Developed as part of SQL learning and internship project practice.
