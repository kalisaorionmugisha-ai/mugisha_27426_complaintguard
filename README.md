# ComplaintGuard: Consumer Complaint Resolution Tracking and Regulatory Escalation System

| | |
|---|---|
| **Student** | Mugisha Kalisa Orion |
| **Student ID** | 27426 |
| **Group** | B |
| **PDB name** | `b_27426_mugisha_complaintguard_db` |
| **Admin user** | `mugisha_admin` |
| **Course / Instructor** | `<Course name>` / Eric Maniraguha, AUCA |

---

## 1. Problem Statement
Financial institutions receive thousands of consumer complaints monthly, but tracking them in spreadsheets or email inboxes causes regulatory response deadlines to be missed and systemic company failures to go unnoticed. The CFPB received over 2.7 million credit reporting complaints in 2024 alone, representing an 85% share of all complaints and a 106% increase from the previous year. Manual tracking cannot scale to enforce deadlines or detect patterns. ComplaintGuard solves this by using PL/SQL to automatically calculate deadlines, enforce resolution logging, and flag non-compliant companies.

## 2. Objectives
**Main objective:** Build an Oracle PL/SQL database that enforces complaint response deadlines, validates resolution actions, and detects companies with unresolved complaint patterns.

**Specific objectives:**
1. Store company, product, issue, complaint, and resolution data in 3NF tables.
2. Calculate regulatory response deadlines automatically with a PL/SQL function.
3. Block closing a complaint without a recorded resolution.
4. Flag complaints within 3 days of breaching their deadline.
5. Record security-relevant data changes in an audit table.
6. Show deadline alerts, overdue complaints, and company-level unresolved patterns in an interactive tool.

## 3. Data Source
| | |
|---|---|
| **Dataset** | Complaint Tracking and Analytics Dashboard Dataset (ChinmayPrakash, Kaggle) |
| **Link** | https://www.kaggle.com/datasets/chinmayprakash12/complaint-tracking-and-analytics-dashboard-dataset |
| **Licence** | CC BY-NC-SA 4.0 |
| **Size** | 100,000+ complaint records, about 34 MB CSV |
| **Raw file** | `data/raw/complaints_raw.csv` |
| **Dataset card** | [`data/dataset_card.md`](data/dataset_card.md) |

## 4. Business Process (Phase I)
**Process:** Complaint Intake, Resolution and Deadline Escalation. A complaint is logged, receives an automatic deadline, is investigated, and can be closed only when a resolution is recorded. A scheduled check flags complaints that are close to, or past, their deadline.

- **Modeling tool:** diagrams.net (draw.io), BPMN with swimlanes.
- **Published diagram link:** [View the BPMN diagram](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&viewer-ui=modern&highlight=0000ff&edit=_blank&layers=1&nav=1&title=ComplaintGuard_BPMN.drawio&dark=auto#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)
- **Diagram and explanation files:** [`docs/business_process/`](docs/business_process/)

## 5. Database Design (Phase II)
![ComplaintGuard ERD](docs/design/ComplaintGuard_ERD.png)

- **Tables (9):** `COMPANIES`, `LOCATIONS`, `PRODUCT_CATEGORIES`, `ISSUE_TYPES`, `COMPLAINTS`, `RESOLUTIONS`, `DEADLINE_ALERTS`, `COMPANY_PATTERNS`, `AUDIT_LOG`.
- **Data dictionary:** [`docs/design/data_dictionary.md`](docs/design/data_dictionary.md)
- **Normalization (UNF to 3NF):** [`docs/design/normalization.md`](docs/design/normalization.md)
- **Storage:** tablespaces `complaintguard_data` (100 MB), `complaintguard_idx` (50 MB), `complaintguard_temp` (50 MB); indexes on every foreign key plus `(status, response_deadline)`.
- **Views:** `vw_complaint_details`, `vw_company_complaint_summary`, `vw_open_complaints`.

## 6. How to Run (in order)
Replace every `<your_password>` with your own password. Never commit real passwords.

**A. Create the PDB and user** (connect as `SYS` to the CDB)
1. `database/setup/01_create_pdb.sql`: creates and opens the PDB `b_27426_mugisha_complaintguard_db`.
2. `database/setup/02_create_user.sql`: creates `mugisha_admin`.
3. `database/setup/03_tablespaces.sql`: creates the tablespaces and assigns them to the user (run inside the PDB).
4. `database/setup/04_archive_log.sql` and `05_verify.sql`: show the log mode, PDB state, users and tablespaces.

**B. Create the schema** (connect as `mugisha_admin` to the PDB)

5. `database/ddl/01_create_tables.sql`
6. `database/ddl/02_constraints.sql`
7. `database/ddl/03_indexes.sql`
8. `database/ddl/04_views.sql`

**C. Load the data**

9. `database/dml/05_staging_load.sql`: creates `staging_complaints`. Then import `data/raw/complaints_raw.csv` into it (SQL Developer: right-click the table, *Import Data*).
10. `database/dml/06_clean.sql`: trims text and fixes state spelling.
11. `database/dml/07_load_tables.sql`: loads the lookup tables and complaints.
12. `database/tests/08_constraint_tests.sql`, `09_cascade_tests.sql`, `10_validation.sql`.

> Load the data **before** creating the weekday trigger (step 17). Otherwise the trigger blocks the load on a weekday.

**D. PL/SQL, triggers and security**

13. `plsql/triggers/01_setup_tables.sql`: creates `holidays` and `security_audit`.
14. `plsql/packages/01_pkg_complaintguard.sql`
15. `plsql/procedures/02_sp_log_complaint.sql`, `03_sp_close_complaint.sql`, `04_sp_flag_approaching_deadlines.sql`
16. `plsql/triggers/02_fn_is_weekday.sql`
17. `plsql/triggers/03_compound_trigger.sql`
18. `plsql/triggers/04_security.sql`: the first part runs as `SYS` in the PDB (role and restricted user), the second as `mugisha_admin` (`sp_secure_search`).
19. `plsql/analytics/01_window_functions.sql`

**E. Tests**

20. `tests/01_test_procedures.sql`, `tests/phase6_tests.sql`, `queries/test_queries.sql`.

## 7. PL/SQL, Triggers and Security (Phases V and VI)
| Object | What it does |
|---|---|
| `pkg_complaintguard` | Package with `fn_calculate_deadline(category, date)` and the custom exceptions `e_no_resolution_recorded` and `e_invalid_resolution_date`. |
| `sp_log_complaint` | Inserts a new `OPEN` complaint and sets its deadline through the package function. Returns the new `complaint_id`. |
| `sp_close_complaint` | Counts resolutions for the complaint; raises `e_no_resolution_recorded` if none exist, otherwise sets the status to `CLOSED`. |
| `sp_flag_approaching_deadlines` | Cursor over open complaints due within 3 days; inserts a row into `deadline_alerts` for each. |
| Window functions | `RANK()` of companies by open complaints, running total by date, `LAG()` of deadlines. |
| `fn_is_weekday` | Returns TRUE on Monday to Friday when today is not listed in `holidays`. |
| `trg_block_weekday_operations` | Compound trigger on `COMPLAINTS`: denies INSERT, UPDATE and DELETE when `fn_is_weekday` is TRUE and records every attempt. |
| `security_audit` + `log_security_attempt` | Audit table written through an autonomous transaction, so denied attempts are saved even though the main transaction fails. |
| `cg_restricted_role` / `cg_restricted_user` | Read-only access (`SELECT` on `complaints` and `companies`). |
| `sp_secure_search` | Uses a bind variable (`:1`) so user input is never concatenated into SQL, which prevents SQL injection. |

Business rules live in PL/SQL, so any front end (including the innovation tool) must obey them.

## 8. Innovation (Phase VII)
- **What it does:** an interactive app on top of the real database. Users log a complaint (calls `sp_log_complaint`), close a complaint (calls `sp_close_complaint`), and view open complaints, deadline alerts and the security audit trail.
- **Tool:** `<Streamlit with python-oracledb | Oracle APEX>`, version `<x.y>`.
- **Rule enforcement:** the app only calls procedures; the Phase VI trigger still denies weekday changes and logs them.
- **Details, connection steps and screenshots:** [`innovation/`](innovation/)

## 9. Data Pipeline, Challenges and Future Work
[![Data pipeline](docs/pipeline/data_pipeline.png)](https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&viewer-ui=modern&highlight=0000ff&edit=_blank&layers=1&nav=1&title=data_pipeline.drawio&dark=auto#R7Zptb+I4EIB/DVL3Q1chodB+5KW9Q7fd3Su9Xd2nyMQmsTB2ZDul3K+/GceBQNjVbnYlQGpVhWScGdsz8/gNOtF49brggnWi+04w7IQB/kdjykmqyQoeOO1Ek04Y5jxn8AESSVaslH0GmeDSyev6lZXV6x+a5NmjokyAhL6Wat2wG5Wm6KaU3Pa9INVVfd2dYMb/8xV2Ay8tOGVm70WrlLA83xcmSkqW2D0Z0Vqt919bKLFfa05S1hDMEiKa0q+c2sxLoyDYFfzJeJr5qvtVwYpUL3uByQhV65qo6cfKm1op+83incvHTIha3Hw9nfDh53W33dRM2l83Z47Y8yJjN5VvtSokZajS7USjdcYtm+UkwdI1ZBPIMrsSvpgInkq4F2wBBkcvTFsOYRp6sVX4vgF1LlNUgXaNFkpan1JdtAHpL8ZKKO3qj1iXzdkdqlmtlqxW0p0PFoM7b6EmDxYhiaKtRpUREMtR2bsXIgrfu07YF9jSOdykeNN9Dy9MiCXoBVVo6GgYXH3OiMEbcOUYPqbTd5UieH6ruzWmvy35i6SpQFNjtcoF4eD4MHjWJFmiSwAHSeE6lERswHXGNcZkc0U09Q0zzDbNfuAJkxgUzIAxtnH07/XH8fUMn3vvg6ZG13UmwCs0M3AQus6RuSqwUVEPLo9YNp59aeo/kTWi6sYqrIQ6nz1oFD94P0P42Wstsb6forVhiqkVs3oDz1kN27DCdr2DHFguZb6enn/c7D8SP8KkW8s/ig2848n5ecDCN8AagIUI2N8FdMRifJOMJctt3sMsgh2pEfcLqE2NKRgSJFSaMjTPpU9Ux1CQOKgO1f75+OBCWpkNuoeC8FAQoeDQzv3TBDtyh5MhmQtm3u26WY4vlCeWK0mqdDwFL9FZARO9AdMAJqpmpHlJRA2N9mx8nmDezuNw0Av78apIOax84qSak9IC0IjpvKk4pCtHUWEYyIJKk5Tiw7efXeJjcEw5SxzW4EDAWSfmsBwt7yxb5acDon9WQPTegGgA0UMgxoIRWV8yCUVo+bwD5EtrPtySpz7EG0tSML9DBCeWK8hO++5I2j9NH8tkBjWLTVlwn93Pn+LJ8Pm+qTOZzp6nH8fPritqWeR+OWYzJuvgmCONVRL86AvHbp6j7JVVBphB+al4ujsrnm7eeGrwdIM8jQrDJTN+ucSTOkftMcqX6cGkUubkQsbgo6QQQEdMGaHlscWhusljaMzOgmcqjxOhDKvLj2guBEljkudakSRDdKt6HLlJoY3SR9j9CvAot7UppFuenRE72wON08DTf4OnAU8f4XkqRDXaGgaZ5bY2bi9dUG4PZqUv7VdteGaA7sVRXXPY1OhyVSUVXCaPH+CqcLJYM7akZHNkqqiaF7uWYbNIYZVUK1UYZ5VIQ1zaH0EjSWMNk4mGbQujsVbuHONKA1bXSorNEY0Rd419IZq7lWDZXIDTtYPBB9FJdj6LvRMDNrgEwBZzltDwGGD07pZ0F78ZsAECNpVSvRBMy32S2qM0s5C3K+EYKE/A8o3NlLxWmiSC4danZAnWX3B1+6UGjkQIU+Zzy2nqCdhBCy+cVcdv1SwVEwHBOhhVKmzP5bTgxLzcXgIvB9n/AxPSwv215OUWeXngkqCnYLguRLlV+R3QfMrdXsQd8AYKnEMLNLm3J5pvvITIzZFdznatF1T5HVytuc3coUKE+Q/z1pGZZCiEWrtDvLJ2yiR3j6RapDXoRPhcOgPX7kQbvKFE4UcRzRaFQQtnclJ9WpSI54bRxjdtTbbKr0X2vkOq8YYmZv5RafB9qiAZ73fSOm9M0iF+AQiPc6GSZSPpvw9OWbklOmW+jeWZe4vwaQabEf6y3/vTxCJsGYvw3GIRXX4sopaxiM4tFr3Lj0WvZSx65xaLm8uPxU3LWNycWyz6lx+LfstY9M8tFoPLj8WgZSwG5xaL20uJhXvnGz/G8vq1n73t/64OSquf1pUFXmH3E7z/AQ==)

Eight stages: data source, quality check and design, database, cleaning and loading, business logic, rules/security/auditing, innovation, final results.

### Challenges and how they were solved
| Challenge | Solution |
|---|---|
| Dates arrived as text (`MM/DD/YYYY`). | Staged everything as `VARCHAR2`, then converted with `TO_DATE` when loading. |
| Inconsistent spelling (for example "Jammu and Kashmir" variants) and stray spaces. | Cleaning script with `TRIM` and a standardising `UPDATE`. |
| One wide CSV with repeated company, product, issue and location values. | Normalised to 3NF; lookup tables filled with `SELECT DISTINCT` and linked back by ID lookups. |
| The weekday trigger blocked loads and tests. | Loaded data first, created triggers last, and used the `holidays` table to test the allowed and denied paths. |
| Denied attempts disappeared when the failed transaction rolled back. | Wrote the audit row with `PRAGMA AUTONOMOUS_TRANSACTION`. |

### Future work
- Add `sp_company_pattern_report` and a `DBMS_SCHEDULER` nightly job so alerts and `COMPANY_PATTERNS` refresh automatically.
- Add audit triggers that write every change on `COMPLAINTS` and `RESOLUTIONS` into `AUDIT_LOG`.
- Read `response_days` from `PRODUCT_CATEGORIES` inside `fn_calculate_deadline` instead of fixed values.
- Add a `USERS`/`EMPLOYEES` table and link `resolved_by` to it.
- Load the full 100,000-row dataset and compare query performance with and without indexes.
`

## 11. References
Akingbade, L. O. (2025). Effective utilization and operation of an online complaint management system for customer satisfaction and low-price supermarkets in Lagos, Nigeria. *GVU Journal of Science, Health and Technology, 10*(1), 176–180. https://zenodo.org/records/16886481

ChinmayPrakash. (2025). *Complaint Tracking and Analytics Dashboard Dataset* [Data set]. Kaggle. https://www.kaggle.com/datasets/chinmayprakash12/complaint-tracking-and-analytics-dashboard-dataset

Consumer Financial Protection Bureau. (2025). *2024 Consumer Response annual report*. https://www.consumerfinance.gov/data-research/research-reports/2024-consumer-response-annual-report/

Itai, M., Ufual, D., & Okorie, U. (2024). Complaint handling strategies and customer advocacy in the Nigerian banking sector. In *Customer advocacy and complaint handling in emerging markets*. Taylor & Francis.

Oracle. (2025). *Oracle Database PL/SQL packages and types reference, 19c*. https://docs.oracle.com/en/database/oracle/oracle-database/19/arpls/
