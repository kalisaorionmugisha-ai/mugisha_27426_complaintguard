-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

INSERT INTO complaints (company_id, location_id, category_id, issue_id, date_received, response_deadline, status)
VALUES (1, 1, 1, 1, SYSDATE, SYSDATE+30, 'OPEN');


SELECT * FROM security_audit;
