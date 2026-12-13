-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

SELECT c.complaint_id, co.company_name, pc.category_name, it.issue_name, c.status
FROM complaints c
JOIN companies co ON c.company_id = co.company_id
JOIN product_categories pc ON c.category_id = pc.category_id
JOIN issue_types it ON c.issue_id = it.issue_id
FETCH FIRST 10 ROWS ONLY;


SELECT co.company_name, COUNT(c.complaint_id) AS total_complaints
FROM complaints c
JOIN companies co ON c.company_id = co.company_id
GROUP BY co.company_name
ORDER BY total_complaints DESC;

SELECT company_name 
FROM companies 
WHERE company_id IN (
    SELECT company_id 
    FROM complaints 
    GROUP BY company_id 
    HAVING COUNT(complaint_id) > 5
);


SELECT * FROM vw_complaint_details FETCH FIRST 10 ROWS ONLY;

SELECT * FROM vw_company_complaint_summary ORDER BY total_complaints DESC;
