-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

CREATE OR REPLACE PACKAGE pkg_complaintguard AS
    e_no_resolution_recorded EXCEPTION;
    e_invalid_resolution_date EXCEPTION;

    FUNCTION fn_calculate_deadline(
        p_category_id IN NUMBER, 
        p_date_received IN DATE
    ) RETURN DATE;
END pkg_complaintguard;
/

CREATE OR REPLACE PACKAGE BODY pkg_complaintguard AS

    FUNCTION fn_calculate_deadline(
        p_category_id IN NUMBER, 
        p_date_received IN DATE
    ) RETURN DATE IS
        v_days NUMBER;
    BEGIN
        IF p_category_id = 1 THEN v_days := 30;
        ELSIF p_category_id = 2 THEN v_days := 45;
        ELSE v_days := 30;
        END IF;
        RETURN TRUNC(p_date_received) + v_days;
    END fn_calculate_deadline;

END pkg_complaintguard;
/
