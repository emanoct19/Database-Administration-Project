
OPTIONS (SKIP=1)

LOAD DATA

INFILE 'students_remaining.csv'

INTO TABLE student

APPEND

FIELDS TERMINATED BY ','

OPTIONALLY ENCLOSED BY '"'

TRAILING NULLCOLS

(
    student_id,
    student_name,
    email,
    phone,
    programme_id INTEGER EXTERNAL
)
