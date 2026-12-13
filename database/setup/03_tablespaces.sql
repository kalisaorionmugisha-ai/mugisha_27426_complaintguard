-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

CREATE TABLESPACE complaintguard_data 
    DATAFILE 'complaintguard_data01.dbf' SIZE 100M 
    AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

CREATE TABLESPACE complaintguard_idx 
    DATAFILE 'complaintguard_idx01.dbf' SIZE 50M 
    AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

CREATE TEMPORARY TABLESPACE complaintguard_temp 
    TEMPFILE 'complaintguard_temp01.dbf' SIZE 50M 
    AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

ALTER USER mugisha_admin DEFAULT TABLESPACE complaintguard_data;
ALTER USER mugisha_admin TEMPORARY TABLESPACE complaintguard_temp;
ALTER USER mugisha_admin QUOTA UNLIMITED ON complaintguard_data;
ALTER USER mugisha_admin QUOTA UNLIMITED ON complaintguard_idx;
