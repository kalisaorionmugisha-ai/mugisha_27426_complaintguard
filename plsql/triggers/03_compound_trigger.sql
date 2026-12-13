-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

CREATE OR REPLACE TRIGGER trg_block_weekday_operations
FOR INSERT OR UPDATE OR DELETE ON complaints
COMPOUND TRIGGER

    BEFORE STATEMENT IS
        v_is_weekday BOOLEAN;
    BEGIN
        v_is_weekday := fn_is_weekday();
        
        IF v_is_weekday THEN
            
            INSERT INTO security_audit (username, table_name, operation, result, message)
            VALUES (USER, 'COMPLAINTS', 'DML', 'DENIED', 'Attempted DML on a weekday/holiday.');
            
          
        END IF;
    END BEFORE STATEMENT;

END trg_block_weekday_operations;
/
