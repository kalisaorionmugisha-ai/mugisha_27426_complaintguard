-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard

CREATE INDEX idx_complaints_company_id ON complaints(company_id) TABLESPACE complaintguard_idx;
CREATE INDEX idx_complaints_location_id ON complaints(location_id) TABLESPACE complaintguard_idx;
CREATE INDEX idx_complaints_category_id ON complaints(category_id) TABLESPACE complaintguard_idx;
CREATE INDEX idx_complaints_issue_id ON complaints(issue_id) TABLESPACE complaintguard_idx;
CREATE INDEX idx_resolutions_complaint_id ON resolutions(complaint_id) TABLESPACE complaintguard_idx;
CREATE INDEX idx_alerts_complaint_id ON deadline_alerts(complaint_id) TABLESPACE complaintguard_idx;
CREATE INDEX idx_patterns_company_id ON company_patterns(company_id) TABLESPACE complaintguard_idx;

CREATE UNIQUE INDEX uq_companies_name ON companies(company_name) TABLESPACE complaintguard_idx;
CREATE INDEX idx_complaints_status_deadline ON complaints(status, response_deadline) TABLESPACE complaintguard_idx;
