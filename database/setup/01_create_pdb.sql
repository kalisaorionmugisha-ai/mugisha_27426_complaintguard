-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

CREATE PLUGGABLE DATABASE b_27426_mugisha_complaintguard_db
  ADMIN USER pdbadmin IDENTIFIED BY "AdminPass123"
  FILE_NAME_CONVERT = ('pdbseed', 'b_27426_mugisha_complaintguard_db');

ALTER PLUGGABLE DATABASE b_27426_mugisha_complaintguard_db OPEN;
ALTER PLUGGABLE DATABASE b_27426_mugisha_complaintguard_db SAVE STATE;
