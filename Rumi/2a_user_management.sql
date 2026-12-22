-- Task 2a: User management (connected as SYSTEM)

CREATE ROLE mec_exam_officer;
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW TO mec_exam_officer;

CREATE USER mec_officer1 IDENTIFIED BY Mec#2026
  DEFAULT TABLESPACE MEC_DATA
  TEMPORARY TABLESPACE TEMP
  QUOTA 50M ON MEC_DATA;

GRANT mec_exam_officer TO mec_officer1;

SELECT username, default_tablespace FROM dba_users WHERE username='MEC_OFFICER1';
SELECT granted_role FROM dba_role_privs WHERE grantee='MEC_OFFICER1';

ALTER SYSTEM SET resource_limit = TRUE;

CREATE PROFILE mec_officer_profile LIMIT
  SESSIONS_PER_USER      2
  IDLE_TIME              15
  FAILED_LOGIN_ATTEMPTS  3
  PASSWORD_LIFE_TIME     90
  PASSWORD_LOCK_TIME     1;

ALTER USER mec_officer1 PROFILE mec_officer_profile;

SELECT username, profile FROM dba_users WHERE username='MEC_OFFICER1';

SELECT resource_name, limit FROM dba_profiles
 WHERE profile='MEC_OFFICER_PROFILE'
   AND resource_name IN ('SESSIONS_PER_USER','IDLE_TIME','FAILED_LOGIN_ATTEMPTS','PASSWORD_LIFE_TIME');

ALTER USER mec_officer1 ACCOUNT LOCK;
SELECT username, account_status FROM dba_users WHERE username='MEC_OFFICER1';

ALTER USER mec_officer1 ACCOUNT UNLOCK;
SELECT username, account_status FROM dba_users WHERE username='MEC_OFFICER1';

CONNECT mec_officer1/Mec#2026
SHOW USER
SELECT * FROM session_privs;
