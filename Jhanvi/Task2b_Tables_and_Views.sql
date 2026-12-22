
-- =====================================================
-- DATABASE ADMINISTRATION PROJECT - MEC
-- Task 2b: Tables, Sample Data and Views
-- =====================================================

-- 1. Department table
CREATE TABLE Department (
    Department_ID NUMBER(5) PRIMARY KEY,
    Department_Name VARCHAR2(100) NOT NULL
);

-- 2. Programme table
CREATE TABLE Programme (
    Programme_ID NUMBER(5) PRIMARY KEY,
    Programme_Name VARCHAR2(100) NOT NULL,
    Department_ID NUMBER(5),
    CONSTRAINT fk_programme_department
        FOREIGN KEY (Department_ID)
        REFERENCES Department(Department_ID)
);

-- 3. Student table
CREATE TABLE Student (
    Student_ID NUMBER(8) PRIMARY KEY,
    Student_Name VARCHAR2(100) NOT NULL,
    Programme_ID NUMBER(5),
    CONSTRAINT fk_student_programme
        FOREIGN KEY (Programme_ID)
        REFERENCES Programme(Programme_ID)
);

-- 4. Course table
CREATE TABLE Course (
    Course_ID NUMBER(5) PRIMARY KEY,
    Course_Name VARCHAR2(100) NOT NULL,
    Programme_ID NUMBER(5),
    CONSTRAINT fk_course_programme
        FOREIGN KEY (Programme_ID)
        REFERENCES Programme(Programme_ID)
);

-- 5. Registration table
CREATE TABLE Registration (
    Registration_ID NUMBER(8) PRIMARY KEY,
    Student_ID NUMBER(8),
    Course_ID NUMBER(5),
    Registration_Date DATE,
    CONSTRAINT fk_registration_student
        FOREIGN KEY (Student_ID)
        REFERENCES Student(Student_ID),
    CONSTRAINT fk_registration_course
        FOREIGN KEY (Course_ID)
        REFERENCES Course(Course_ID)
);

-- 6. Attendance table
CREATE TABLE Attendance (
    Attendance_ID NUMBER(8) PRIMARY KEY,
    Registration_ID NUMBER(8),
    Attendance_Date DATE,
    Attendance_Status VARCHAR2(20),
    CONSTRAINT fk_attendance_registration
        FOREIGN KEY (Registration_ID)
        REFERENCES Registration(Registration_ID)
);

-- 7. Retrieve student records
SELECT Student_ID, Student_Name
FROM Student
ORDER BY Student_ID;

-- 8. Retrieve department records
SELECT *
FROM Department;

-- 9. Retrieve programme records
SELECT *
FROM Programme;

-- 10. Retrieve registration records
SELECT *
FROM Registration;

-- 11. Create complex registration summary view
CREATE OR REPLACE VIEW REGISTRATION_SUMMARY AS
SELECT
    s.Student_ID,
    s.Student_Name,
    p.Programme_Name,
    d.Department_Name,
    r.Registration_ID,
    c.Course_Name,
    r.Registration_Date
FROM Student s
JOIN Programme p
    ON s.Programme_ID = p.Programme_ID
JOIN Department d
    ON p.Department_ID = d.Department_ID
JOIN Registration r
    ON s.Student_ID = r.Student_ID
JOIN Course c
    ON r.Course_ID = c.Course_ID;

-- 12. Display the view
SELECT *
FROM REGISTRATION_SUMMARY;

-- =====================================================
-- END OF TASK 2b
-- =====================================================
