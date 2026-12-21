
-- Task 2b: Tables, Data Import and Complex View

-- Run as SYSTEM
CREATE TABLESPACE MEC_DATA
DATAFILE 'C:\ORACLEXE\ORADATA\XE\MEC_DATA01.DBF'
SIZE 50M
AUTOEXTEND ON NEXT 10M MAXSIZE 300M;

-- Assign tablespace and storage quota
ALTER USER MEC_STAFF
DEFAULT TABLESPACE MEC_DATA
QUOTA 10M ON MEC_DATA;

-- Connect as MEC_STAFF
CONNECT MEC_STAFF@XE

-- Create Department table
CREATE TABLE DEPARTMENT (
    Department_ID NUMBER(5) PRIMARY KEY,
    Department_Name VARCHAR2(100),
    Department_Location VARCHAR2(100),
    HOD_Name VARCHAR2(100),
    Contact_Number VARCHAR2(20)
);

-- Create Programme table
CREATE TABLE PROGRAMME (
    Programme_ID NUMBER(5) PRIMARY KEY,
    Programme_Name VARCHAR2(100),
    Degree_Level VARCHAR2(50),
    Duration NUMBER(2),
    Department_ID NUMBER(5)
        REFERENCES DEPARTMENT(Department_ID)
);

-- Verify table creation
SELECT TABLE_NAME FROM USER_TABLES;

-- Import data using SQL*Loader in Windows CMD.
-- Run the following two commands separately in CMD:
-- sqlldr userid=MEC_STAFF@XE control=department.ctl log=department.log
-- sqlldr userid=MEC_STAFF@XE control=programme.ctl log=programme.log

-- After importing, continue in SQL*Plus as MEC_STAFF.

-- Format query output
SET LINESIZE 150
SET PAGESIZE 50
COLUMN DEPARTMENT_NAME FORMAT A20
COLUMN DEPARTMENT_LOCATION FORMAT A20
COLUMN HOD_NAME FORMAT A20
COLUMN CONTACT_NUMBER FORMAT A18

-- Verify Department records
SELECT * FROM DEPARTMENT;

COLUMN PROGRAMME_NAME FORMAT A25
COLUMN DEGREE_LEVEL FORMAT A15

-- Verify Programme records
SELECT * FROM PROGRAMME;

-- Create complex view
CREATE VIEW MEC_PROGRAMME_VIEW AS
SELECT P.Programme_ID,
       P.Programme_Name,
       P.Degree_Level,
       P.Duration,
       D.Department_Name,
       D.Department_Location
FROM PROGRAMME P
JOIN DEPARTMENT D
ON P.Department_ID = D.Department_ID;

-- Verify complex view
SELECT * FROM MEC_PROGRAMME_VIEW;

-- Grant restricted access to existing MEC_CLIENT user
GRANT SELECT ON MEC_PROGRAMME_VIEW TO MEC_CLIENT;

-- Connect as MEC_CLIENT
CONNECT MEC_CLIENT@XE

-- Verify permitted view access
SELECT * FROM MEC_STAFF.MEC_PROGRAMME_VIEW;

-- Verify restricted table access
-- Expected result: ORA-00942
SELECT * FROM MEC_STAFF.DEPARTMENT;
