OPTIONS (SKIP=1)
LOAD DATA
INFILE 'programme.csv'
INSERT INTO TABLE PROGRAMME
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
TRAILING NULLCOLS
(
Programme_ID,
Programme_Name,
Degree_Level,
Duration,
Department_ID
)