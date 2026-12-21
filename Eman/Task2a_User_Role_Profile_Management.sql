
-- Task 2(a): User, Role and Profile Management
-- Middle East College Database Administration Project

-- 1. Create Database User
CREATE USER EMAN_STAFF IDENTIFIED BY Eman123;

-- 2. Create Database Role
CREATE ROLE COLLEGE_STAFF_ROLE;

-- 3. Grant Privileges to Role
GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW
TO COLLEGE_STAFF_ROLE;

-- 4. Grant Role to User
GRANT COLLEGE_STAFF_ROLE TO EMAN_STAFF;

-- 5. Enable Resource Limitations
ALTER SYSTEM SET RESOURCE_LIMIT = TRUE;

-- 6. Create User Profile
CREATE PROFILE COLLEGE_STAFF_PROFILE LIMIT
SESSIONS_PER_USER 2
FAILED_LOGIN_ATTEMPTS 3
PASSWORD_LIFE_TIME 45;

-- 7. Assign Profile to User
ALTER USER EMAN_STAFF
PROFILE COLLEGE_STAFF_PROFILE;

-- 8. Change User Password
ALTER USER EMAN_STAFF IDENTIFIED BY Eman19;

-- 9. Expire User Password
ALTER USER EMAN_STAFF PASSWORD EXPIRE;
