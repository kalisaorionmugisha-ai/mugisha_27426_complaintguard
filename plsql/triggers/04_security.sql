-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

--in sys_adm
ALTER SESSION SET CONTAINER = b_27426_mugisha_complaintguard_db;

CREATE ROLE cg_restricted_role;
GRANT SELECT ON mugisha_admin.complaints TO cg_restricted_role;
GRANT SELECT ON mugisha_admin.companies TO cg_restricted_role;

CREATE USER cg_restricted_user IDENTIFIED BY "Restricted123";
GRANT CREATE SESSION TO cg_restricted_user;
GRANT cg_restricted_role TO cg_restricted_user;

--in pdb_adm 

CREATE OR REPLACE PROCEDURE sp_secure_search(p_company_id IN NUMBER) IS
    v_count NUMBER;
BEGIN
    
    EXECUTE IMMEDIATE 'SELECT COUNT(*) FROM complaints WHERE company_id = :1' INTO v_count USING p_company_id;
    DBMS_OUTPUT.PUT_LINE('Count: ' || v_count);
END;
/
