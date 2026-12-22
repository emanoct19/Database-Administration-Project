LOAD DATA
INFILE 'student.csv'
APPEND INTO TABLE student
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(student_id, first_name, last_name, gender,
 date_of_birth DATE "DD-MON-RR", email, phone_number, address,
 admission_date DATE "DD-MON-RR", programme_id)