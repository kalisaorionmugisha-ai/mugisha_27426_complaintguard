-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

SELECT COUNT(*) FROM complaints WHERE company_id = 1;
DELETE FROM companies WHERE company_id = 1;
SELECT COUNT(*) FROM complaints WHERE company_id = 1;
ROLLBACK; 
