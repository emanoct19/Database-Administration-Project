LOAD DATA
INFILE 'exam_result.csv'
APPEND INTO TABLE exam_result
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(result_id, student_id, registration_id, exam_type,
 exam_date DATE "DD-MON-RR", total_marks, marks_obtained, grade)