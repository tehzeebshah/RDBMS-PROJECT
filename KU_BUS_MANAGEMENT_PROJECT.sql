
-- 1. DRIVERS

CREATE TABLE drivers (
    driver_id SERIAL PRIMARY KEY,
    driver_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    license_no VARCHAR(50) UNIQUE NOT NULL
);


-- 2. ROUTES

CREATE TABLE routes (
    route_id SERIAL PRIMARY KEY,
    route_name VARCHAR(100) NOT NULL
);


-- 3. BUSES

CREATE TABLE buses (
    bus_id SERIAL PRIMARY KEY,
    bus_number VARCHAR(20) UNIQUE,
    capacity INT NOT NULL,
    driver_id INT REFERENCES drivers(driver_id),
    route_id INT REFERENCES routes(route_id)
);


-- 4. STUDENTS

CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    department VARCHAR(100),
    year INT,
    bus_id INT REFERENCES buses(bus_id)
);


-- 5. TICKETS

CREATE TABLE tickets (
    ticket_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(student_id),
    bus_id INT REFERENCES buses(bus_id),
    amount INT NOT NULL,
    issue_date DATE NOT NULL
);


-- 6. ATTENDANCE

CREATE TABLE attendance (
    attendance_id SERIAL PRIMARY KEY,
    student_id INT REFERENCES students(student_id),
    bus_id INT REFERENCES buses(bus_id),
    attendance_date DATE NOT NULL,
    status VARCHAR(20)
);

CREATE INDEX idx_student_bus ON students(bus_id);
CREATE INDEX idx_ticket_student ON tickets(student_id);
CREATE INDEX idx_attendance_student ON attendance(student_id);

INSERT INTO drivers(driver_name, phone, license_no) VALUES
('Ali Khan','0300-1111111','LIC1001'),
('Sohail Ahmed','0300-1111112','LIC1002'),
('Imran Shah','0300-1111113','LIC1003'),
('Zubair Khattak','0300-1111114','LIC1004'),
('Nadeem Siddiqui','0300-1111115','LIC1005'),
('Bashir Gul','0300-1111116','LIC1006'),
('Furqan Ali','0300-1111117','LIC1007'),
('Aamir Rizvi','0300-1111118','LIC1008'),
('Saleem Baig','0300-1111119','LIC1009'),
('Yasir Qureshi','0300-1111120','LIC1010');

INSERT INTO routes(route_name) VALUES
('Gulshan to KU'),
('Saddar to KU'),
('Nazimabad to KU'),
('Korangi to KU'),
('Orangi to KU'),
('Malir to KU'),
('Landhi to KU'),
('Defence to KU'),
('Scheme 33 to KU'),
('Clifton to KU');

INSERT INTO buses(bus_number, capacity, driver_id, route_id) VALUES
('BUS-101',50,1,1),
('BUS-102',50,2,2),
('BUS-103',50,3,3),
('BUS-104',50,4,4),
('BUS-105',50,5,5),
('BUS-106',50,6,6),
('BUS-107',50,7,7),
('BUS-108',50,8,8),
('BUS-109',50,9,9),
('BUS-110',50,10,10);

INSERT INTO students(student_name, department, year, bus_id) VALUES
('Student 1','CS',1,1), ('Student 2','CS',1,1), ('Student 3','CS',1,1),
('Student 4','IT',2,2), ('Student 5','IT',2,2), ('Student 6','IT',2,2),
('Student 7','SE',3,3), ('Student 8','SE',3,3), ('Student 9','SE',3,3),
('Student 10','Math',4,4), ('Student 11','Math',4,4), ('Student 12','Math',4,4),
('Student 13','Physics',5,5), ('Student 14','Physics',5,5), ('Student 15','Physics',5,5),
('Student 16','Bio',6,6), ('Student 17','Bio',6,6), ('Student 18','Bio',6,6),
('Student 19','Chemistry',7,7), ('Student 20','Chemistry',7,7), ('Student 21','Chemistry',7,7),
('Student 22','Stats',8,8), ('Student 23','Stats',8,8), ('Student 24','Stats',8,8),
('Student 25','Economics',9,9), ('Student 26','Economics',9,9), ('Student 27','Economics',9,9),
('Student 28','IR',10,10), ('Student 29','IR',10,10), ('Student 30','IR',10,10),

-- Remaining 20 to make total 50
('Student 31','CS',1,1), ('Student 32','CS',1,1), ('Student 33','CS',1,1),
('Student 34','IT',2,2), ('Student 35','IT',2,2), ('Student 36','IT',2,2),
('Student 37','SE',3,3), ('Student 38','SE',3,3), ('Student 39','SE',3,3),
('Student 40','Math',4,4), ('Student 41','Math',4,4), ('Student 42','Math',4,4),
('Student 43','Physics',5,5), ('Student 44','Physics',5,5), ('Student 45','Physics',5,5),
('Student 46','Bio',6,6), ('Student 47','Bio',6,6), ('Student 48','Bio',6,6),
('Student 49','Chemistry',7,7), ('Student 50','Chemistry',7,7);

INSERT INTO tickets(student_id, bus_id, amount, issue_date) VALUES
(1,1,500,'2025-01-01'),
(2,1,500,'2025-01-02'),
(3,1,500,'2025-01-03'),
(4,2,550,'2025-01-04'),
(5,2,550,'2025-01-05'),
(6,2,550,'2025-01-06'),
(7,3,600,'2025-01-07'),
(8,3,600,'2025-01-08'),
(9,3,600,'2025-01-09'),
(10,4,650,'2025-01-10');

INSERT INTO attendance(student_id, bus_id, attendance_date, status) VALUES
(1,1,'2025-01-01','Present'),
(2,1,'2025-01-01','Absent'),
(3,1,'2025-01-01','Present'),
(4,2,'2025-01-01','Present'),
(5,2,'2025-01-01','Absent'),
(6,2,'2025-01-01','Present'),
(7,3,'2025-01-01','Present'),
(8,3,'2025-01-01','Absent'),
(9,3,'2025-01-01','Present'),
(10,4,'2025-01-01','Present');

-- View All Tables in One File

-- 1. View Buses
SELECT * FROM Buses;

-- 2. View Drivers
SELECT * FROM Drivers;

-- 3. View Routes
SELECT * FROM Routes;

-- 4. View Students
SELECT * FROM Students;

-- 5. View Tickets
SELECT * FROM Tickets;

-- 6. View Attendance
SELECT * FROM Attendance;

