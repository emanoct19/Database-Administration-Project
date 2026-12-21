-- =========================================================
-- Task 2(b): Table Creation, Data Import and Complex View
-- Database Administration Project
-- =========================================================

-- 1. Check the current database user
SHOW USER;

-- 2. Create COURSE table
CREATE TABLE COURSE (
    COURSE_ID NUMBER(10) PRIMARY KEY,
    COURSE_NAME VARCHAR2(100),
    COURSE_CODE VARCHAR2(15),
    CREDIT_HOURS NUMBER(2),
    SEMESTER VARCHAR2(20),
    DEPARTMENT_ID NUMBER(10),
    LECTURER_ID NUMBER(10)
);

-- 3. Create LECTURER table
CREATE TABLE LECTURER (
    LECTURER_ID NUMBER(10) PRIMARY KEY,
    FIRST_NAME VARCHAR2(50),
    LAST_NAME VARCHAR2(50),
    EMAIL VARCHAR2(100),
    PHONE_NUMBER VARCHAR2(20),
    QUALIFICATION VARCHAR2(100),
    DEPARTMENT_ID NUMBER(10)
);

-- 4. Import COURSE data using SQL*Loader
-- Run separately in Windows Command Prompt:
-- sqlldr userid=SYSTEM control=course.ctl log=course.log

-- 5. Import LECTURER data using SQL*Loader
-- Run separately in Windows Command Prompt:
-- sqlldr userid=SYSTEM control=lecturer.ctl log=lecturer.log

-- 6. Verify COURSE records
SELECT * FROM COURSE;

-- 7. Verify LECTURER records
SELECT * FROM LECTURER;

-- 8. Create complex view
CREATE OR REPLACE VIEW COURSE_LECTURER_VIEW AS
SELECT
    C.COURSE_ID,
    C.COURSE_NAME,
    C.COURSE_CODE,
    C.CREDIT_HOURS,
    C.SEMESTER,
    L.LECTURER_ID,
    L.FIRST_NAME,
    L.LAST_NAME,
    L.QUALIFICATION
FROM COURSE C
JOIN LECTURER L
ON C.LECTURER_ID = L.LECTURER_ID;

-- 9. Verify complex view
SELECT * FROM COURSE_LECTURER_VIEW;