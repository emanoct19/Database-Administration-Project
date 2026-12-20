LOAD DATA
INFILE 'C:\Users\Dell\DBA\course.csv'
APPEND
INTO TABLE COURSE
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
    Course_ID,
    Course_Name,
    Course_Code,
    Credit_Hours,
    Semester,
    Department_ID,
    Lecturer_ID
)
