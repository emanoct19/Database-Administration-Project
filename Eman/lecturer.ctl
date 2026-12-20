LOAD DATA
INFILE 'C:\Users\Dell\DBA\lecturer.csv'
APPEND
INTO TABLE LECTURER
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
    Lecturer_ID,
    First_Name,
    Last_Name,
    Email,
    Phone_Number,
    Qualification,
    Department_ID
)
