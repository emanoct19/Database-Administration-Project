
-- =====================================================
-- DATABASE ADMINISTRATION PROJECT - MIDDLE EAST COLLEGE
-- Student: Jhanvi
-- Task 2a: User, Role and Profile Management
-- Oracle AI Database 26ai Free
-- =====================================================

-- 1. Create MEC_DATA tablespace
CREATE TABLESPACE MEC_DATA
DATAFILE '/opt/oracle/oradata/FREE/mec_data01.dbf'
SIZE 100M
AUTOEXTEND ON
NEXT 10M
MAXSIZE 500M;

-- 2. Create database role
CREATE ROLE REGISTRATION_ROLE;

-- 3. Grant privileges to the role
GRANT CREATE SESSION TO REGISTRATION_ROLE;
GRANT CREATE TABLE TO REGISTRATION_ROLE;
GRANT CREATE VIEW TO REGISTRATION_ROLE;

-- 4. Create database user
-- Replace the placeholder with your database password
CREATE USER REGISTRATION_USER
IDENTIFIED BY "YOUR_PASSWORD"
DEFAULT TABLESPACE MEC_DATA
TEMPORARY TABLESPACE TEMP
QUOTA 100M ON MEC_DATA;

-- 5. Assign role to user
GRANT REGISTRATION_ROLE TO REGISTRATION_USER;

-- 6. Create security profile
CREATE PROFILE REGISTRATION_PROFILE LIMIT
FAILED_LOGIN_ATTEMPTS 3
PASSWORD_LIFE_TIME 90
IDLE_TIME 15;

-- 7. Assign profile to user
ALTER USER REGISTRATION_USER
PROFILE REGISTRATION_PROFILE;

-- 8. Enable resource limits
ALTER SYSTEM SET RESOURCE_LIMIT = TRUE;

-- 9. Lock the user account
ALTER USER REGISTRATION_USER ACCOUNT LOCK;

-- 10. Unlock the user account
ALTER USER REGISTRATION_USER ACCOUNT UNLOCK;

-- 11. Set default tablespace and quota
ALTER USER REGISTRATION_USER
DEFAULT TABLESPACE MEC_DATA;

ALTER USER REGISTRATION_USER
QUOTA 100M ON MEC_DATA;

-- =====================================================
-- END OF TASK 2a
-- =====================================================
