-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

INSERT INTO locations (state, city)
SELECT DISTINCT TRIM(state), TRIM(city) FROM staging_complaints
WHERE state IS NOT NULL AND city IS NOT NULL;

INSERT INTO product_categories (category_name)
SELECT DISTINCT TRIM(product) FROM staging_complaints
WHERE product IS NOT NULL;

INSERT INTO issue_types (issue_name)
SELECT DISTINCT TRIM(issue) FROM staging_complaints
WHERE issue IS NOT NULL;

INSERT INTO companies (company_name)
SELECT DISTINCT name FROM staging_complaints
WHERE name IS NOT NULL;

-- Load Complaints (We will use a subquery to match the ID numbers)
INSERT INTO complaints (company_id, location_id, category_id, issue_id, date_received, response_deadline, status)
SELECT 
    (SELECT company_id FROM companies WHERE company_name = s.name AND ROWNUM = 1),
    (SELECT location_id FROM locations WHERE state = TRIM(s.state) AND city = TRIM(s.city) AND ROWNUM = 1),
    (SELECT category_id FROM product_categories WHERE category_name = TRIM(s.product) AND ROWNUM = 1),
    (SELECT issue_id FROM issue_types WHERE issue_name = TRIM(s.issue) AND ROWNUM = 1),
    TO_DATE(s.date_received, 'MM/DD/YYYY'),
    TO_DATE(s.date_received, 'MM/DD/YYYY') + 30,
    'CLOSED'
FROM staging_complaints s
WHERE s.date_received IS NOT NULL
AND s.name IS NOT NULL
AND s.product IS NOT NULL
AND s.issue IS NOT NULL
AND ROWNUM <= 500;

COMMIT;
