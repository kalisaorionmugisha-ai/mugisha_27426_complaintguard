-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

CREATE OR REPLACE PROCEDURE sp_close_complaint(
    p_complaint_id IN NUMBER
) IS
    v_res_count NUMBER;
BEGIN
    SELECT COUNT(*) INTO v_res_count FROM resolutions WHERE complaint_id = p_complaint_id;
    
    IF v_res_count = 0 THEN
        RAISE pkg_complaintguard.e_no_resolution_recorded;
    END IF;

    UPDATE complaints SET status = 'CLOSED' WHERE complaint_id = p_complaint_id;
EXCEPTION
    WHEN pkg_complaintguard.e_no_resolution_recorded THEN
        DBMS_OUTPUT.PUT_LINE('Cannot close: No resolution recorded.');
        RAISE;
END;
/
