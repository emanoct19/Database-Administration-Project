
LOAD DATA
INFILE 'students.csv'
INTO TABLE Student
APPEND
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
(
    Student_ID,
    Student_Name
)
