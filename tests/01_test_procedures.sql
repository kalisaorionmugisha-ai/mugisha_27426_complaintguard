-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

SET SERVEROUTPUT ON;

DECLARE
    v_new_id NUMBER;
BEGIN
    sp_log_complaint(1, 1, 1, 1, SYSDATE, v_new_id);
    DBMS_OUTPUT.PUT_LINE('Success: Created complaint ' || v_new_id);
END;
/

BEGIN
    sp_close_complaint(1); 
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Caught Expected Error: ' || SQLERRM);
END;
/
