CREATE DATABASE hostel_db;
USE hostel_db;

-- Table: Students
CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    department VARCHAR(50),
    contact_number VARCHAR(20)
);

-- Table: Rooms
CREATE TABLE rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    room_number VARCHAR(10) NOT NULL,
    room_type_id INT,
    capacity INT NOT NULL
);

-- Table: Room Types
CREATE TABLE room_types (
    room_type_id INT PRIMARY KEY AUTO_INCREMENT,
    type_name VARCHAR(50) NOT NULL,
    fee DECIMAL(10,2) NOT NULL
);

-- Table: Allocation Records
CREATE TABLE allocation_records (
    allocation_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    room_id INT,
    check_in_date DATE,
    check_out_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (room_id) REFERENCES rooms(room_id)
);

-- Table: Fees
CREATE TABLE fees (
    fee_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    amount_paid DECIMAL(10,2),
    payment_date DATE,
    FOREIGN KEY (student_id) REFERENCES students(student_id)
);

-- Add Foreign Key for room_type_id in rooms
ALTER TABLE rooms
ADD CONSTRAINT fk_room_type
FOREIGN KEY (room_type_id) REFERENCES room_types(room_type_id);


-- Room Types
INSERT INTO room_types (type_name, fee) VALUES
('Single', 5000),
('Double', 3000),
('Triple', 2000);

-- Rooms
INSERT INTO rooms (room_number, room_type_id, capacity) VALUES
('A101', 1, 1),
('A102', 2, 2),
('B201', 2, 2),
('B202', 3, 3);

-- Students
INSERT INTO students (full_name, gender, department, contact_number) VALUES
('Ali Raza', 'Male', 'Computer Science', '03001234567'),
('Maria Khan', 'Female', 'Business', '03217654321'),
('Zain Ahmed', 'Male', 'Electrical', '03019876543');

-- Allocation Records
INSERT INTO allocation_records (student_id, room_id, check_in_date, check_out_date) VALUES
(1, 1, '2025-01-10', NULL),
(2, 2, '2025-01-12', NULL),
(3, 4, '2025-01-15', NULL);

-- Fees
INSERT INTO fees (student_id, amount_paid, payment_date) VALUES
(1, 5000, '2025-01-10'),
(2, 3000, '2025-01-12');


-- Sample Queries
-- 1. List all students with their room number and type
SELECT s.full_name, r.room_number, rt.type_name
FROM students s
JOIN allocation_records a ON s.student_id = a.student_id
JOIN rooms r ON a.room_id = r.room_id
JOIN room_types rt ON r.room_type_id = rt.room_type_id;

-- 2. Check available rooms by type
SELECT r.room_number, rt.type_name, r.capacity
FROM rooms r
JOIN room_types rt ON r.room_type_id = rt.room_type_id
WHERE r.room_id NOT IN (SELECT room_id FROM allocation_records WHERE check_out_date IS NULL);

-- 3. Total fees paid by each student
SELECT s.full_name, SUM(f.amount_paid) AS total_paid
FROM students s
JOIN fees f ON s.student_id = f.student_id
GROUP BY s.student_id;

-- 4. Allocation history for a student
SELECT s.full_name, r.room_number, rt.type_name, a.check_in_date, a.check_out_date
FROM allocation_records a
JOIN students s ON a.student_id = s.student_id
JOIN rooms r ON a.room_id = r.room_id
JOIN room_types rt ON r.room_type_id = rt.room_type_id
WHERE s.full_name = 'Ali Raza';
