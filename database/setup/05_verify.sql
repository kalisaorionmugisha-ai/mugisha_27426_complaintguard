-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard
SELECT name, open_mode 
FROM v$pdbs 
WHERE name = 'B_27426_MUGISHA_COMPLAINTGUARD_DB';

SELECT username, default_tablespace, temporary_tablespace 
FROM dba_users 
WHERE username = 'MUGISHA_ADMIN';

SELECT tablespace_name, file_name, bytes / 1024 / 1024 AS size_mb, autoextensible, maxbytes / 1024 / 1024 AS max_size_mb
FROM dba_data_files
WHERE tablespace_name IN ('COMPLAINTGUARD_DATA', 'COMPLAINTGUARD_IDX')
UNION ALL
SELECT tablespace_name, file_name, bytes / 1024 / 1024 AS size_mb, autoextensible, maxbytes / 1024 / 1024 AS max_size_mb
FROM dba_temp_files
WHERE tablespace_name = 'COMPLAINTGUARD_TEMP';

SELECT log_mode FROM v$database;
