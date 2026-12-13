-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

CREATE OR REPLACE PROCEDURE sp_log_complaint(
    p_company_id IN NUMBER,
    p_location_id IN NUMBER,
    p_category_id IN NUMBER,
    p_issue_id IN NUMBER,
    p_date_received IN DATE,
    p_complaint_id OUT NUMBER
) IS
BEGIN
    INSERT INTO complaints (company_id, location_id, category_id, issue_id, date_received, response_deadline, status)
    VALUES (p_company_id, p_location_id, p_category_id, p_issue_id, p_date_received, pkg_complaintguard.fn_calculate_deadline(p_category_id, p_date_received), 'OPEN')
    RETURNING complaint_id INTO p_complaint_id;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error logging complaint: ' || SQLERRM);
        RAISE;
END;
/
