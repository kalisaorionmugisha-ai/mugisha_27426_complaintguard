-- Name: Mugisha Kalisa Orion
-- Student ID: 27426
-- Group: B
-- Project: ComplaintGuard
CREATE TABLE staging_complaints (
    sno VARCHAR2(50),
    date_received VARCHAR2(50),
    time_received VARCHAR2(50),
    cid VARCHAR2(50),
    name VARCHAR2(255),
    product VARCHAR2(255),
    sub_product VARCHAR2(255),
    issue VARCHAR2(255),
    sub_issue VARCHAR2(255),
    response VARCHAR2(500),
    city VARCHAR2(100),
    state VARCHAR2(100),
    consent VARCHAR2(50),
    source VARCHAR2(50),
    category VARCHAR2(50),
    audit_status VARCHAR2(50),
    start_dt VARCHAR2(50),
    days VARCHAR2(50),
    resolution_dt VARCHAR2(50),
    response_to_customer VARCHAR2(255),
    timely VARCHAR2(50),
    satisfaction VARCHAR2(50),
    complaint_id VARCHAR2(50)
) TABLESPACE complaintguard_data;
