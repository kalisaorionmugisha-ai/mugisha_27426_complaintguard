-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

SELECT COUNT(*) FROM staging_complaints;
SELECT COUNT(*) FROM complaints;
SELECT COUNT(*) FROM companies;
SELECT COUNT(*) FROM locations;

SELECT COUNT(*) FROM complaints c
LEFT JOIN companies co ON c.company_id = co.company_id
WHERE co.company_id IS NULL;
