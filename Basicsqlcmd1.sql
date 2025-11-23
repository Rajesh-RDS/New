/*****************************************************************************************
   SCHOOL MANAGEMENT SYSTEM DATABASE
   =================================
   This script creates a school management database with the following tables:
       1. students
       2. teachers
       3. courses
       4. enrollments
       5. attendance

   Each section contains:
       - Table creation (IF NOT EXISTS)
       - Dummy data insertion
*****************************************************************************************/


/*******************************************
 * 1. CREATE DATABASE
 *******************************************/
CREATE DATABASE IF NOT EXISTS school_management;

-- Select the database
USE school_management;



/*******************************************
 * 2. TABLE: STUDENTS
 * Stores basic student information
 *******************************************/
CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    dob DATE,                -- Date of Birth
    gender VARCHAR(10),
    class VARCHAR(20)        -- Class or grade e.g., "5A"
);

-- Insert sample student records
INSERT INTO students (first_name, last_name, dob, gender, class) VALUES
('John', 'Doe', '2010-05-14', 'Male', '5A'),
('Emily', 'Smith', '2011-08-22', 'Female', '4B'),
('Liam', 'Brown', '2009-12-01', 'Male', '6A');



/*******************************************
 * 3. TABLE: TEACHERS
 * Stores teacher details
 *******************************************/
CREATE TABLE IF NOT EXISTS teachers (
    teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    subject VARCHAR(50)       -- Subject handled by teacher
);

-- Insert sample teachers
INSERT INTO teachers (first_name, last_name, subject) VALUES
('Sarah', 'Johnson', 'Math'),
('Michael', 'Clark', 'Science'),
('Anna', 'Wilson', 'English');



/*******************************************
 * 4. TABLE: COURSES
 * Course details including assigned teacher
 *******************************************/
CREATE TABLE IF NOT EXISTS courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    teacher_id INT,
    CONSTRAINT fk_course_teacher
        FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id)
);

-- Insert sample courses
INSERT INTO courses (course_name, teacher_id) VALUES
('Algebra Basics', 1),
('Physics Fundamentals', 2),
('English Grammar', 3);



/*******************************************
 * 5. TABLE: ENROLLMENTS
 * Tracks which student is enrolled in which course
 *******************************************/
CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    CONSTRAINT fk_enroll_student
        FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enroll_course
        FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- Insert sample enrollment records
INSERT INTO enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2024-01-10'),
(2, 3, '2024-01-15'),
(3, 2, '2024-01-12');



/*******************************************
 * 6. TABLE: ATTENDANCE
 * Tracks daily attendance for students per course
 *******************************************/
CREATE TABLE IF NOT EXISTS attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    attendance_date DATE,
    status VARCHAR(20),   -- Present / Absent / Late etc.
    CONSTRAINT fk_att_student FOREIGN KEY (student_id)
        REFERENCES students(student_id),
    CONSTRAINT fk_att_course FOREIGN KEY (course_id)
        REFERENCES courses(course_id)
);

-- Insert sample attendance records
INSERT INTO attendance (student_id, course_id, attendance_date, status) VALUES
(1, 1, '2024-02-01', 'Present'),
(2, 3, '2024-02-01', 'Absent'),
(3, 2, '2024-02-01', 'Present');



/*****************************************************************************************
   END OF SQL SCRIPT
*****************************************************************************************/
