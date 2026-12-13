-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

CREATE OR REPLACE PROCEDURE sp_flag_approaching_deadlines IS
    CURSOR c_approaching IS
        SELECT complaint_id FROM complaints 
        WHERE status = 'OPEN' AND response_deadline BETWEEN SYSDATE AND SYSDATE + 3;
    v_id NUMBER;
BEGIN
    OPEN c_approaching;
    LOOP
        FETCH c_approaching INTO v_id;
        EXIT WHEN c_approaching%NOTFOUND;
        
        INSERT INTO deadline_alerts (complaint_id, alert_type)
        VALUES (v_id, 'APPROACHING');
    END LOOP;
    CLOSE c_approaching;
END;
/
