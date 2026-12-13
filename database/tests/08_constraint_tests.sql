-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard
INSERT INTO companies (company_id, company_name) VALUES (1, 'Test Company');
INSERT INTO complaints (company_id, location_id, category_id, issue_id, date_received, response_deadline, status)
VALUES (1, 1, 1, 1, SYSDATE, SYSDATE + 30, 'INVALID_STATUS');
