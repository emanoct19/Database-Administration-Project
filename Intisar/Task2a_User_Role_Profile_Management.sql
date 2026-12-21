
-- Task 2a: User, Role and Profile Management
-- Run as SYSTEM in Oracle SQL*Plus.

-- Create user
SET VERIFY OFF
ACCEPT staff_password CHAR PROMPT 'Enter new password: ' HIDE
CREATE USER MEC_STAFF IDENTIFIED BY "&staff_password";

-- Create role
CREATE ROLE MEC_STAFF_ROLE;

-- Grant privileges to role
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW,
CREATE SEQUENCE TO MEC_STAFF_ROLE;

-- Assign role to user
GRANT MEC_STAFF_ROLE TO MEC_STAFF;

-- Verify role assignment
SELECT GRANTEE, GRANTED_ROLE
FROM DBA_ROLE_PRIVS
WHERE GRANTEE = 'MEC_STAFF';

-- Create profile
CREATE PROFILE MEC_STAFF_PROFILE LIMIT
SESSIONS_PER_USER 2
FAILED_LOGIN_ATTEMPTS 5;

-- Enable resource limits
ALTER SYSTEM SET RESOURCE_LIMIT = TRUE;

-- Assign profile to user
ALTER USER MEC_STAFF PROFILE MEC_STAFF_PROFILE;

-- Verify profile assignment
SELECT USERNAME, PROFILE
FROM DBA_USERS
WHERE USERNAME = 'MEC_STAFF';

-- Change user password
ACCEPT new_password CHAR PROMPT 'Enter new password: ' HIDE
ALTER USER MEC_STAFF IDENTIFIED BY "&new_password";

-- Revoke privilege
REVOKE CREATE SEQUENCE FROM MEC_STAFF_ROLE;

-- Verify remaining privileges
SELECT PRIVILEGE
FROM ROLE_SYS_PRIVS
WHERE ROLE = 'MEC_STAFF_ROLE';

UNDEFINE staff_password
UNDEFINE new_password
