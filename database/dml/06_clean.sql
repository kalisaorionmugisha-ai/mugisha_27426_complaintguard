UPDATE staging_complaints SET state = 'Jammu and Kashmir' WHERE UPPER(state) LIKE '%JAMMU%';
UPDATE staging_complaints SET city = TRIM(city), state = TRIM(state);
