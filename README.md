# 📚 Library Management System
## 🏛️ Overview
The Library Management System (LMS) is a database project designed to manage books, users, and transactions across multiple library branches efficiently. Built using SQL, this system ensures seamless record-keeping, optimized borrowing processes, and history of issued books with due date.

## 🔹 Features
- 📖 Books & User Management: Maintain records of books and users who are registered.
- 📊 Query Execution: Add new records and keep track.

## 🛠 Database Schema & Tables
- Books → Stores book details.
- Users → Stores user details.
- transactions → Handles book borrowing transactions and stores book and user id from both tables.

## 🔍 SQL Queries for Data Insights
- 📌 CREATE new DATABASE LIBRARY_DB to store all tables 
- 📌 CREATE new tables Books, Users and transactions
- 📌 INSERT new records in Books and Users table 
- 📌 To issue user a book from Books table a new record is created in transaction table. In transaction table the issued_on field stores current date and due_date is calculated by adding 14 days to current date. On other hand available_copies field in Books table is decreased by 1.
- 📌 Query to return book updates transactions table with current date on return_date field and updates status to returned. In Books table available_copies field value is increased by 1.
- 📌 SELECT * FROM table_name; queries display the table with records and field names.-
- 📌 A query to generate a list of overdue books from transactions table where current date has exceeded due_date . 
- 📌 A query to get list of books issued so far and the borrower who issued the book from transactions table.
 
- 📌 A query on transaction table to generate a list of overdue books where current date has exceeded due_date . 
- 📌A query on transaction table to show list of books issued so far and the borrower(user) who issued the book
