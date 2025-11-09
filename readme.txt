Hostel Room Allocation System (SQL Database Project)

This project is a structured relational database system designed in MySQL Workbench to manage hostel operations efficiently. It stores and organizes information about Students, Rooms, Room Types, Allocation Records, and Fees, ensuring data consistency and supporting queries for real-world hostel management.

Project Overview:

The system is designed to handle:

Student personal and academic details
Room information and types
Room allocation history
Fee records and payments

The database is fully normalized and uses Primary Keys and Foreign Keys to enforce referential integrity and prevent redundancy.

Database Relationships:

One Room Type can be assigned to multiple Rooms
One Room can host multiple Students over time (via allocation records)
One Student can have multiple Allocation Records (history of stays)
One Student can have multiple Fee Records

Database Tables:

Students: Stores student details such as full name, gender, department, and contact information.
Rooms: Contains room information, linked to room types.
Room Types: Defines room categories and fee structure.
Allocation Records: Tracks which student is allocated to which room along with check-in and check-out dates.
Fees: Stores fee payment details for students.

Sample Data:

Room Types: Single, Double, Triple
Rooms: A101, A102, B201, B202
Students: Ali Raza, Maria Khan, Zain Ahmed
Allocation Records: Assign students to rooms with dates
Fees: Records of payments made by students

Usage Instructions

Clone or download this repository.
Open MySQL Workbench.
Run the SQL script hostel_db.sql to create the database and tables, and insert sample data.
Run sample queries or create your own queries to manage allocations, rooms, and fee records.

Learning Outcomes:

Understanding relational database design and normalization
Creating and linking multiple tables using primary and foreign keys
Executing SQL queries for data insertion, update, join, and retrieval
Building a real-world administrative system simulation