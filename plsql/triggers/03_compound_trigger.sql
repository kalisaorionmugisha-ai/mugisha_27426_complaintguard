-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

CREATE OR REPLACE PROCEDURE log_security_attempt(
    p_table IN VARCHAR2, 
    p_operation IN VARCHAR2, 
    p_result IN VARCHAR2, 
    p_message IN VARCHAR2
) IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO security_audit (username, table_name, operation, result, message)
    VALUES (USER, p_table, p_operation, p_result, p_message);
    COMMIT; 
END;
/

CREATE OR REPLACE TRIGGER trg_block_weekday_operations
FOR INSERT OR UPDATE OR DELETE ON complaints
COMPOUND TRIGGER

    BEFORE STATEMENT IS
    BEGIN
        IF fn_is_weekday() THEN
            log_security_attempt('COMPLAINTS', 'DML', 'DENIED', 'Blocked: Weekday/Holiday DML.');
            RAISE_APPLICATION_ERROR(-20005, 'Operations are not allowed on weekdays or holidays.');
        ELSE
            log_security_attempt('COMPLAINTS', 'DML', 'ALLOWED', 'Operation permitted on weekend.');
        END IF;
    END BEFORE STATEMENT;

END trg_block_weekday_operations;
/
