-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

CREATE OR REPLACE FUNCTION fn_is_weekday RETURN BOOLEAN IS
    v_day VARCHAR2(10);
    v_holiday_count NUMBER;
BEGIN
    v_day := TO_CHAR(SYSDATE, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH');
    

    SELECT COUNT(*) INTO v_holiday_count FROM holidays WHERE TRUNC(holiday_date) = TRUNC(SYSDATE);
    
    IF v_day IN ('MON', 'TUE', 'WED', 'THU', 'FRI') AND v_holiday_count = 0 THEN
        RETURN TRUE;  
    ELSE
        RETURN FALSE; 
    END IF;
END;
/
