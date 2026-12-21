OPTIONS (SKIP=1)
LOAD DATA
INFILE 'department.csv'
INSERT INTO TABLE DEPARTMENT
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
Department_ID,
Department_Name,
Department_Location,
HOD_Name,
Contact_Number
)