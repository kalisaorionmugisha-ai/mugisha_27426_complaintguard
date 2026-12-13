-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard


CREATE OR REPLACE VIEW vw_complaint_details AS
SELECT c.complaint_id, co.company_name, pc.category_name, it.issue_name, 
       c.date_received, c.response_deadline, c.status
FROM complaints c
JOIN companies co ON c.company_id = co.company_id
JOIN product_categories pc ON c.category_id = pc.category_id
JOIN issue_types it ON c.issue_id = it.issue_id;

CREATE OR REPLACE VIEW vw_company_complaint_summary AS
SELECT co.company_name, pc.category_name, COUNT(c.complaint_id) AS total_complaints
FROM complaints c
JOIN companies co ON c.company_id = co.company_id
JOIN product_categories pc ON c.category_id = pc.category_id
GROUP BY co.company_name, pc.category_name;

CREATE OR REPLACE VIEW vw_open_complaints AS
SELECT complaint_id, company_id, date_received, response_deadline, status
FROM complaints
WHERE status = 'OPEN'
WITH CHECK OPTION;
