ALTER TABLE complaints ADD CONSTRAINT fk_complaints_company FOREIGN KEY (company_id) REFERENCES companies(company_id) ON DELETE CASCADE;
ALTER TABLE complaints ADD CONSTRAINT fk_complaints_location FOREIGN KEY (location_id) REFERENCES locations(location_id) ON DELETE SET NULL;
ALTER TABLE complaints ADD CONSTRAINT fk_complaints_category FOREIGN KEY (category_id) REFERENCES product_categories(category_id);
ALTER TABLE complaints ADD CONSTRAINT fk_complaints_issue FOREIGN KEY (issue_id) REFERENCES issue_types(issue_id);

ALTER TABLE resolutions ADD CONSTRAINT fk_resolutions_complaint FOREIGN KEY (complaint_id) REFERENCES complaints(complaint_id) ON DELETE CASCADE;

ALTER TABLE deadline_alerts ADD CONSTRAINT fk_alerts_complaint FOREIGN KEY (complaint_id) REFERENCES complaints(complaint_id) ON DELETE CASCADE;

ALTER TABLE company_patterns ADD CONSTRAINT fk_patterns_company FOREIGN KEY (company_id) REFERENCES companies(company_id) ON DELETE CASCADE;
ALTER TABLE company_patterns ADD CONSTRAINT fk_patterns_category FOREIGN KEY (category_id) REFERENCES product_categories(category_id) ON DELETE CASCADE;

ALTER TABLE audit_log ADD CONSTRAINT fk_audit_complaint FOREIGN KEY (complaint_id) REFERENCES complaints(complaint_id) ON DELETE SET NULL;
ALTER TABLE audit_log ADD CONSTRAINT fk_audit_resolution FOREIGN KEY (resolution_id) REFERENCES resolutions(resolution_id) ON DELETE SET NULL;

ALTER TABLE complaints ADD CONSTRAINT ck_complaints_status CHECK (status IN ('OPEN', 'CLOSED', 'ESCALATED'));
ALTER TABLE product_categories ADD CONSTRAINT ck_category_response_days CHECK (response_days > 0);
ALTER TABLE resolutions ADD CONSTRAINT ck_resolution_date CHECK (resolution_date >= TRUNC(SYSDATE) - 10000);
