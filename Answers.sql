-- Student Records Management DB
-- Nairobi, Kenya (Final Project)

-- Drop DB if exists (safe for reruns)
DROP DATABASE IF EXISTS StudentRecordsDB;
CREATE DATABASE StudentRecordsDB;
USE StudentRecordsDB;

-- TABLES

-- Table: Departments
CREATE TABLE Departments (
    DepartmentID INT AUTO_INCREMENT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
);

-- Table: Lecturers
CREATE TABLE Lecturers (
    LecturerID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

-- Table: Courses
CREATE TABLE Courses (
    CourseID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    CreditHours INT NOT NULL,
    DepartmentID INT,
    LecturerID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID),
    FOREIGN KEY (LecturerID) REFERENCES Lecturers(LecturerID)
);

-- Table: Students
CREATE TABLE Students (
    StudentID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Gender ENUM('Male', 'Female', 'Other'),
    DateOfBirth DATE,
    NationalID VARCHAR(20) UNIQUE,
    PhoneNumber VARCHAR(15),
    Email VARCHAR(100) UNIQUE,
    Address VARCHAR(255) DEFAULT 'Nairobi, Kenya'
);

-- Table: Enrollments (bridge table for Many-to-Many)
CREATE TABLE Enrollments (
    EnrollmentID INT AUTO_INCREMENT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE NOT NULL DEFAULT (CURRENT_DATE),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    UNIQUE(StudentID, CourseID) -- Prevent duplicate enrollments
);

-- Table: Grades
CREATE TABLE Grades (
    GradeID INT AUTO_INCREMENT PRIMARY KEY,
    EnrollmentID INT,
    Grade CHAR(2) CHECK (Grade IN ('A', 'B', 'C', 'D', 'E', 'F')),
    ExamDate DATE,
    FOREIGN KEY (EnrollmentID) REFERENCES Enrollments(EnrollmentID)
);

-- SAMPLE DATA

-- Departments
INSERT INTO Departments (DepartmentName)
VALUES ('Computer Science'),
       ('Business Administration'),
       ('Nursing'),
       ('Education');

-- Lecturers
INSERT INTO Lecturers (FullName, Email, DepartmentID)
VALUES ('Dr. James Mwangi', 'james.mwangi@university.ac.ke', 1),
       ('Prof. Grace Wanjiku', 'grace.wanjiku@university.ac.ke', 2),
       ('Dr. Peter Otieno', 'peter.otieno@university.ac.ke', 3),
       ('Mr. Samuel Kariuki', 'samuel.kariuki@university.ac.ke', 4);

-- Courses
INSERT INTO Courses (CourseName, CreditHours, DepartmentID, LecturerID)
VALUES ('Database Systems', 3, 1, 1),
       ('Business Law', 4, 2, 2),
       ('Medical Ethics', 3, 3, 3),
       ('Curriculum Development', 3, 4, 4),
       ('Web Development', 3, 1, 1);

-- Students
INSERT INTO Students (FullName, Gender, DateOfBirth, NationalID, PhoneNumber, Email, Address)
VALUES ('Alice Njeri', 'Female', '2002-05-12', '34567890', '0712345678', 'alice.njeri@student.ac.ke', 'Westlands, Nairobi'),
       ('Brian Otieno', 'Male', '2001-11-23', '56789012', '0723456789', 'brian.otieno@student.ac.ke', 'Kasarani, Nairobi'),
       ('Cynthia Achieng', 'Female', '2003-02-17', '67890123', '0734567890', 'cynthia.achieng@student.ac.ke', 'South B, Nairobi'),
       ('David Kamau', 'Male', '2000-07-30', '78901234', '0745678901', 'david.kamau@student.ac.ke', 'Karen, Nairobi');

-- Enrollments
INSERT INTO Enrollments (StudentID, CourseID, EnrollmentDate)
VALUES (1, 1, '2025-01-10'),
       (1, 5, '2025-01-10'),
       (2, 2, '2025-01-12'),
       (2, 1, '2025-01-12'),
       (3, 3, '2025-01-14'),
       (4, 4, '2025-01-16');

-- Grades
INSERT INTO Grades (EnrollmentID, Grade, ExamDate)
VALUES (1, 'A', '2025-06-10'),
       (2, 'B', '2025-06-12'),
       (3, 'C', '2025-06-15'),
       (4, 'B', '2025-06-18'),
       (5, 'A', '2025-06-20'),
       (6, 'B', '2025-06-22');

-- TEST QUERY

SELECT s.FullName AS Student, c.CourseName, g.Grade
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c ON e.CourseID = c.CourseID
LEFT JOIN Grades g ON e.EnrollmentID = g.EnrollmentID;
