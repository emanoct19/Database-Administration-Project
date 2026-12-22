CREATE TABLE student (
  student_id     NUMBER(8) PRIMARY KEY,
  first_name     VARCHAR2(30) NOT NULL,
  last_name      VARCHAR2(30) NOT NULL,
  gender         CHAR(1) CHECK (gender IN ('M','F')),
  date_of_birth  DATE,
  email          VARCHAR2(60) UNIQUE,
  phone_number   VARCHAR2(15),
  address        VARCHAR2(80),
  admission_date DATE,
  programme_id   NUMBER(4)
) TABLESPACE MEC_DATA;

CREATE TABLE exam_result (
  result_id        NUMBER(8) PRIMARY KEY,
  student_id       NUMBER(8) NOT NULL REFERENCES student(student_id),
  registration_id  NUMBER(8),
  exam_type        VARCHAR2(20),
  exam_date        DATE,
  total_marks      NUMBER(3),
  marks_obtained   NUMBER(5,2),
  grade            VARCHAR2(2)
) TABLESPACE MEC_DATA;

SELECT table_name, tablespace_name FROM user_tables;
DESC student
DESC exam_result

SET LINESIZE 200
SET PAGESIZE 50
SELECT * FROM student;
SELECT * FROM exam_result;

CREATE OR REPLACE VIEW v_student_performance AS
SELECT s.student_id,
       s.first_name || ' ' || s.last_name AS student_name,
       s.programme_id,
       COUNT(e.result_id)             AS exams_taken,
       ROUND(AVG(e.marks_obtained),2) AS avg_marks,
       MAX(e.marks_obtained)          AS highest_mark
FROM   student s
JOIN   exam_result e ON e.student_id = s.student_id
GROUP  BY s.student_id, s.first_name, s.last_name, s.programme_id;

SELECT * FROM v_student_performance;
DESC v_student_performance
