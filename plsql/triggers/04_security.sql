-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

ALTER SESSION SET CONTAINER = b_27426_mugisha_complaintguard_db;

CREATE ROLE cg_restricted_role;
GRANT SELECT ON mugisha_admin.complaints TO cg_restricted_role;
GRANT SELECT ON mugisha_admin.companies TO cg_restricted_role;

CREATE USER cg_restricted_user IDENTIFIED BY "Restricted123";
GRANT CREATE SESSION TO cg_restricted_user;
GRANT cg_restricted_role TO cg_restricted_user;
