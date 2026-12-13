-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard
UPDATE staging_complaints SET state = 'Jammu and Kashmir' WHERE UPPER(state) LIKE '%JAMMU%';
UPDATE staging_complaints SET city = TRIM(city), state = TRIM(state);
