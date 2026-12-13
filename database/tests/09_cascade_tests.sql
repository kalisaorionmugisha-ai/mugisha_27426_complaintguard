SELECT COUNT(*) FROM complaints WHERE company_id = 1;
DELETE FROM companies WHERE company_id = 1;
SELECT COUNT(*) FROM complaints WHERE company_id = 1;
ROLLBACK; 
