-- File: task2_student_db_mysql.sql
DROP DATABASE IF EXISTS student_database;
CREATE DATABASE student_database;
USE student_database;

CREATE TABLE student_table (
  Student_id INT PRIMARY KEY AUTO_INCREMENT,
  Stu_name VARCHAR(100) NOT NULL,
  Department VARCHAR(100),
  email_id VARCHAR(150) UNIQUE,
  Phone_no VARCHAR(20),
  Address VARCHAR(255),
  Date_of_birth DATE,
  Gender VARCHAR(10) CHECK (Gender IN ('Male','Female','Other')),
  Major VARCHAR(100),
  GPA DECIMAL(3,2) CHECK (GPA BETWEEN 0 AND 10),
  Grade CHAR(1) CHECK (Grade IN ('A','B','C','D','F'))
) ENGINE=InnoDB;

-- 10 records
INSERT INTO student_table
(Stu_name, Department, email_id, Phone_no, Address, Date_of_birth, Gender, Major, GPA, Grade) VALUES
('Aarav Sharma',   'CSE', 'aarav.sharma@uni.in',   '9876543210', 'Gurugram, Haryana',         '2003-04-15', 'Male',   'Databases', 8.70, 'A'),
('Isha Patel',     'ECE', 'isha.patel@uni.in',     '9810022334', 'Ahmedabad, Gujarat',        '2002-11-30', 'Female', 'VLSI',      6.20, 'B'),
('Rohan Mehta',    'IT',  'rohan.mehta@uni.in',    '9001234567', 'Pune, Maharashtra',         '2001-06-08', 'Male',   'Networks',  4.80, 'C'),
('Diya Nair',      'CSE', 'diya.nair@uni.in',      '8080808080', 'Kochi, Kerala',             '2003-02-20', 'Female', 'AI',        9.10, 'A'),
('Arjun Reddy',    'ME',  'arjun.reddy@uni.in',    '9123456789', 'Hyderabad, Telangana',      '2002-09-05', 'Male',   'Design',    5.50, 'B'),
('Neha Gupta',     'CE',  'neha.gupta@uni.in',     '9999912345', 'Ghaziabad, Uttar Pradesh',  '2003-12-01', 'Female', 'Structures',7.20, 'B'),
('Vikram Singh',   'CSE', 'vikram.singh@uni.in',   '9811122233', 'Noida, Uttar Pradesh',      '2002-07-22', 'Male',   'Security',  9.50, 'A'),
('Aditi Joshi',    'IT',  'aditi.joshi@uni.in',    '8822001100', 'Mumbai, Maharashtra',       '2001-10-10', 'Female', 'Cloud',     8.10, 'A'),
('Karthik Iyer',   'ECE', 'karthik.iyer@uni.in',   '9700000001', 'Chennai, Tamil Nadu',       '2003-05-25', 'Male',   'Signals',   4.20, 'D'),
('Sana Khan',      'ME',  'sana.khan@uni.in',      '9090909090', 'Hyderabad, Telangana',      '2002-03-03', 'Female', 'Thermal',   6.80, 'B');

-- 3) All students, sort by grade desc (tie-break by GPA)
SELECT * FROM student_table
ORDER BY Grade DESC, GPA DESC, Stu_name;

-- 4) Male students
SELECT * FROM student_table WHERE Gender = 'Male';

-- 5) GPA < 5.0
SELECT * FROM student_table WHERE GPA < 5.00 ORDER BY GPA ASC;

-- 6) Update email and grade (example: Student_id = 3)
UPDATE student_table
SET email_id = 'rohan.updated@uni.in',
    Grade = 'B'
WHERE Student_id = 3;

-- 7) Names and ages of Grade 'B'
SELECT
  Stu_name,
  TIMESTAMPDIFF(YEAR, Date_of_birth, CURDATE()) AS Age
FROM student_table
WHERE Grade = 'B'
ORDER BY Stu_name;

-- 8) Average GPA by Department and Gender
SELECT Department, Gender, ROUND(AVG(GPA), 2) AS avg_gpa
FROM student_table
GROUP BY Department, Gender
ORDER BY Department, Gender;

-- 9) Rename table
RENAME TABLE student_table TO student_info;

-- 10) Student(s) with highest GPA
SELECT Stu_name
FROM student_info
WHERE GPA = (SELECT MAX(GPA) FROM student_info);
