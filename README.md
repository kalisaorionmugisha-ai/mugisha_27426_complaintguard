# ComplaintGuard: Consumer Complaint Resolution Tracking and Regulatory Escalation System

**Student:** Mugisha Kalisa Orion
**Student ID:** 27426
**Course:** INSY 8311 – Database Development with PL/SQL
**Instructor:** Eric Maniraguha

---

# ComplaintGuard: Consumer Complaint Resolution Tracking and Regulatory Escalation System

## Problem Statement
Financial institutions receive thousands of consumer complaints monthly, but tracking them in spreadsheets or email inboxes causes regulatory response deadlines to be missed and systemic company failures to go unnoticed. The CFPB received over 2.7 million credit reporting complaints in 2024 alone, representing an 85% share of all complaints and a 106% increase from the previous year. Manual tracking cannot scale to enforce deadlines or detect patterns. ComplaintGuard solves this by using PL/SQL to automatically calculate deadlines, enforce resolution logging, and flag non-compliant companies.

## Objectives
**Main objective:** Build an Oracle PL/SQL database that enforces complaint response deadlines, validates resolution actions, and detects companies with unresolved complaint patterns.

**Specific objectives:**
1. Store company, product, issue, complaint, and resolution data in 3NF tables.
2. Calculate regulatory response deadlines automatically with a PL/SQL function.
3. Block closing a complaint without a recorded resolution using triggers.
4. Flag complaints within 3 days of breaching their deadline and escalate them via a stored procedure.
5. Record every data change in an audit log.
6. Show deadline alerts, overdue complaints, and company-level unresolved patterns on a live dashboard.

## Data Source
**Dataset:** Complaint Tracking and Analytics Dashboard Dataset
**Link:** https://www.kaggle.com/datasets/chinmayprakash12/complaint-tracking-and-analytics-dashboard-dataset
**Size:** 100,000 complaint records (34.06 MB CSV)
**Language:** English
**Privacy:** Anonymized records; no personally identifying consumer information.

## Innovation
**Option:** User Interface + Smart Automation.

**Tools:** Oracle APEX (or Streamlit with python-oracledb) for the dashboard; DBMS_SCHEDULER for nightly automation.

**How it works:** Intake officers log complaints through the APEX app, which calls `sp_log_complaint`; a trigger calculates the deadline. Investigators record resolutions; `sp_close_complaint` succeeds only if a resolution row exists. The nightly DBMS_SCHEDULER job runs `sp_flag_approaching_deadlines` and `sp_company_pattern_report`, refreshing the alert queue and company pattern table. The dashboard displays deadline urgency, overdue complaints, and company-level unresolved patterns.

## Planned Tables

| Table | Purpose |
|---|---|
| **COMPANIES** | Company identifiers and names |
| **PRODUCT_CATEGORIES** | Lookup: Mortgage, Debt collection, Credit reporting, Checking account, etc. |
| **ISSUE_TYPES** | Lookup: Incorrect information, Improper use of report, etc. |
| **COMPLAINTS** | Core complaint record: ID, date received, company, product, issue, response deadline, status |
| **RESOLUTIONS** | Resolution action recorded for each complaint (who, what, when) |
| **DEADLINE_ALERTS** | Alerts for complaints approaching or past deadline |
| **COMPANY_PATTERNS** | Precomputed company-level unresolved complaint counts by category |
| **AUDIT_LOG** | All INSERT/UPDATE/DELETE on COMPLAINTS and RESOLUTIONS |

## Planned PL/SQL Features

| Feature | Where It Is Used |
|---|---|
| **Function** `fn_calculate_deadline` | Returns the regulatory deadline date based on product category and receipt date |
| **Procedure** `sp_log_complaint` | Validates and inserts a complaint; calls `fn_calculate_deadline` |
| **Procedure** `sp_close_complaint` | Attempts to close a complaint; raises exception if no resolution recorded |
| **Procedure** `sp_flag_approaching_deadlines` | Scans open complaints and inserts DEADLINE_ALERTS rows for those within 3 days of breach |
| **Procedure** `sp_company_pattern_report` | Counts unresolved complaints per company per category; writes to COMPANY_PATTERNS |
| **Cursor** overdue complaint report | Loops through open complaints past deadline to build the escalation list |
| **Trigger on COMPLAINTS** (BEFORE INSERT) | Calculates and sets the response deadline automatically |
| **Trigger on COMPLAINTS** (BEFORE UPDATE) | Blocks changing status to 'CLOSED' if no RESOLUTION row exists |
| **Trigger on COMPLAINTS** | Blocks setting a resolution date earlier than the complaint date |
| **Audit triggers** | Log every INSERT/UPDATE/DELETE on COMPLAINTS and RESOLUTIONS |
| **Package** `pkg_complaintguard` | Groups deadline, resolution, and pattern functions |
| **Custom exceptions** | `e_no_resolution_recorded`, `e_invalid_resolution_date` |
| **Scheduler job** `JOB_NIGHTLY_DEADLINE_CHECK` | Runs `sp_flag_approaching_deadlines` and `sp_company_pattern_report` every night |

---

## Phase I – Business Process Modeling

### Selected business process
**Complaint Intake, Resolution and Deadline Escalation.** This process follows a consumer complaint from the moment it is received until it is closed with a recorded resolution or escalated because its regulatory deadline is at risk.

- An **intake officer** logs the complaint in the APEX app; `sp_log_complaint` validates it and a trigger calculates the response deadline.
- An **investigator** investigates and records a resolution; `sp_close_complaint` allows closure only when a resolution exists.
- A **nightly DBMS_SCHEDULER job** flags complaints within 3 days of their deadline or overdue and refreshes company-level patterns.
- A **compliance manager** reviews the dashboard and decides whether to escalate.

It is the most important process in the system because it is where deadlines, resolution enforcement and pattern detection come together, and where manual tracking fails today.

### Modeling tool
**diagrams.net (draw.io)** – BPMN with swimlanes (Consumer, Intake Officer, ComplaintGuard System, Investigator, Compliance Manager, Scheduler Job). Create, update and read activities are colour-coded to show where data is generated.

### Published diagram link
- Link:https://viewer.diagrams.net/?tags=%7B%7D&lightbox=1&viewer-ui=modern&highlight=0000ff&edit=_blank&layers=1&nav=1&title=ComplaintGuard_BPMN.drawio&dark=auto#R5V1rd6K6Gv41rtX9Ye/FRdR+tOrM7lm29Wh7ZuaTK0LEnALxQKjt/vUnCQS5VSmtBpmZvWZLCKB5nveaN6Gjj9zXNXJgR590lGFHU9h/+shCwPaBSw+Q1dHHHU0zsbt1APKIHQLf+nO1dT3aSjt4wIVRl5Ho8p11oadmPjZhELB+6duLh7iv332w3dxhCzq0xXqNbqPqxiC6tfUWtVz3elGD7Yuvo+4bFuif+AuoStwaIgsGmY4EY4egbbbRxJ4HTZJpA76Pd9lua+xkn7oFNiw0LEzgFFt/IItsolatqyj7E39DZG/EozVxxgWid9wQbICFd6mm4kCK4fQxJu+e3o/5CDpOCtf4OR3t28evTX6nDz3y+dsRpXi/+BEBeRODS+ArPXezIa5DG1T6cY09EpNA7Ynj+AJ2HjjI9uhnB67ZlS/QJ4iCNYybXWRZrO9N9KgX4ITlhNbZr0na6Odbj4Bn2NFG9PMcBtgJCcIeI5HH6D+GwHKQRzsok4A+EMRnr25md/d/xE+jXwa+pn7r4VFLiQ7ELiT+Gz3epKikx2O42/NOVQS74ud048NYuoyY+DHp7eTGVYGkfWIsPwz5tBLkwQ65DvAYRhvso38ovoCBT295s9sgAhdbYLK+O6pPstwICPAFObpKCTnS5NHYMXKcEXawzx+tQ9UyYJ/fyMfPMHWmx/+wM/G3+5a9cs3/lNPKC0IX+owKlMzQ94BzIjqovSIfNG1wkA/iUA4hSnRKowixNtjfWoQA7G8ZIYQeUR7Wa2QyYjSFC4lhkkMGrb1kOKAdcl7U4i0gkLliV7MpHczFv6cNUhZ6TypB9PYS5IC2eIEBQTYguEGawtCkEqHbXiIc1hQIeCYzHXfAo1FFgwjRG0glhNFeQryrGRbmBlqhwz3Lf+EVMxnjm7vFcjH6ezJ+mk7mDTIcA6luZlDJzaTXoG0Ac9FmFg0aHgysbhmOA22lRzjyMyIToKVC0ClYQWeGA8QjQ328woRgtyRGJXibo5R60HegzSyrY50G724R7m4WbFXPoq1K9SPJIlxVwdvHoWdBKwb6iAIAvimwUEqwyYu70OIFmkR/SsU5XLmIQWmmYL1iB8B7i7IOWx9boUmiAxQEYZyNsGBg+mjLaHUimS8ReTVHgiQfJ9J4MjkAzOePiXywAVvWaOFw5cBJBVVQAeNTCf4cmhBRt5CNrvns4R2Vfdtlv1OWAlC1JmkA6Fmjr9L464EJTbMM5tXA6BpKQeMz6+DkAM/lIvN8SHKSInfpR4P/fvLyQ7bBdHDAjMOIK5ckG+VhgtZIntVgqf8GkYZUSj+c0GhYAA7WpUzrmQO4Kg0KOsbNvGPQT8ocviC4y5gP1l8JoMMmPaL2g5ZEQSxdPZxNfnbYLIjvSjMlurAdIi9lSCVGpeCiscRYQD49kTcUdPzp8Ge9jVvWP5rNsJLZDEkcUJV+o0hQKffUWBIE26WD7WVKNwyjrsgChMk+NQSOFSTwOxg/h1tOieB8FDCyFDB6WQZ0VZkMsCsFkf4Gu6swOI7+x73JPEFqepcFlowBAYIMHf3baeA2inDn0O4X0JY5VUkqpRhPKe/HMw1l8j6K5P1m8u1hPmHye7+YzB/pB0J9Sp4xVCgjHCbpa29JP5qhQzXAMtH33GlIrho93M2mw9v7xwU9uHqYTdhMNh0z1mn4NL59XE4fvp+GMf0iY9R+ljIDI0cZRSplBhdNmcc9QTbQfGYM8dNVDrGhQOwEDR3ovytIvUTWlvYheLcsieaTxcP06fH24X4hkzy9LHlUrVHssauFH/LNS2RF8rYlMToFhs1LSCTb1qjdXjb0lGxsrmVrjs86lzzFkHcvuR4pyL+PWZQKX1FA5LmWal/MVzTDt6wWXVy48MeYSxT76wLqUsVecE7mPIVWnty0eque8Z7H8BTJ/dNsPHxkTmbGSwwIIGHAfzLrNJo+LCbjTtHucx+B5yAZkPu85LncgRw3NCXPDbnOZO+iTcK+agVGtsAvpidFPpqAbH6yKQknQxzLIUBfvm748BzmxCM8gsgEDhTeuBJ6t8ER6rsNIOITZHOW6dyzLPy1XqPwn8P/XSAD6LcOqeR3olmnkIeHVyLjUHQU5U1Xq8agYXC/XLTGT+afLBBsVjhZQbGfSFCAQ2EOIrnHFHKLzzo5KEhsQWwB6BgQVih/xvgglxy4zuUG+nLDg0lgtjRAiJfKQJlRgdrLgy3V86sKdlPDgj2k7HcnQQKX/o6YYMq5gSAIGFPYdLWHWKEzdQhOXfdcQQ0UfAK5egB6VkVynK2yJV+pcrS05diyvKOVLYJelqhkoHxB5C1DGe5vnoIzFUqhujm/oq9Jpsw9/s0ZwwYgiUJE0Ik87n242ENUwyDPlkYYNZeL7l9LNT8oycI0rFz6iGtxnAYMFYcB9F9eLb9GPjyRh1kBdaEVkmpZmVqCLEzgXXT4QUPLtQPsJdhufQzMDRXoZE47iKcjQj/grgWLPdj/ttDrpDyRM0YbuXnsZN2lWC0htXbarlb6cHmxxg9ENjzPpHdYmPrGUhJ43cnEqAlBWHAqLybpanlGSLUJw8h3l6sfPlXdkBQjjCfD8fT2frIcTmkDL2v5MZzf395/F+g//GcyHz9NzpiaykUdRgF8qbZhBi4Weu3b036KOsouLePc0tKHW+wTMTuxpr4AK4dlU1nD+1/L2fDxcTJnE9aSSNDXm0QCGOMNrcJeOEVO4NA3415Bid9IbyFWTlIANtjGHnAm+9abPZOULGtoMDNkG/YwLe9g8zlqYgsm4w7RwwjwbUiEZyMWg6W5UQ9BH7JNXV6yAyAHDq0eHPvROBMg8BWRn+y6v4z46FdyKR2sn/Et+cGvpF8JjFoLQdRrgqhJgVBNARjDmUC4P/wVP6EEQr2FEHZrQqhLVouimL1VYBj1wLDPa6PSvs47ktItgPMLvrOv3iXh07tIfMpNmHJA/73jiRRN2D0W7icJfV4hR7+Zf3Kkq9xbPIGOFXhL3WeLRaak+l3233aGoyJx4eMOsplPXSTJjjOx0v27udmbmvfnrI8GohosXEgSZE4pUv2a9qfbOBeikhdotNBqDX4vCHsthPC6JoTGiSDkme00gqwrq8tJ0jOnMnLJvhspfAsrj69cGARsU11NWTt498flE0BUBXyYAT3JcYCoMm2VOKo1k1ViMKTmRmo4loM2Ylg3wzWQLFFiHV+70KiZqhKDITl0+3TqKqnFbltIrtZMYDUE2ANpZbVTxRstmj8Rk8Ml8vgy1eV+McMyWr568aDXTJTtxaBBQUclC3ndRp1cM50mBkOehWzjRIBaMxNjn3cmoELyWcQyrTN1NRMtkhGqMoNaSQceMnUeTls5H5rYt6KNAX+LPLSmKNlEdM8wqpKy0gNUPVfNUfMBDc5Eq3WTYELfXFjUvd9jtFV2TFNqwrgvG5dY65NUMbcLk7r5rP14yHP2inPZLQCkZnLKPu+cTQVnL1XY2zZ/T6tbXpUaE3mqLCm6bZfg1E03yRWcL/PBy1CNluf9Fn52t5t1s6/7X+tmD/KvIKh3/wZ72Vrd1F3CvAZNNn86rZfsmZESJyvazTau6GdBrHKFPLaduXghZ0vmnLW6+b9k1OQ5hckq9nZZt7o5wGQ4muMYliHUDrewbr3VuUEqgpLe/qFdglMzdyRdcD7uGJaLW2qXhrN6hieH1rGV95E8+pbvA+/Xy20OURi7KbT5ey948xev3hNOWGr1Xm7xXu7td6oidUchp+KrCz6ygPOki3VHPgQERjuQs6mIE63ML3t7emFvqIYhqZ0byU9uEbu1GoKkNmgYkl//QpkT7+8H+Pth+BJ5vluvw/ICShRvnQvU3MYZXaNhoH79W0OOiefxLZnKQB1HoI6hAyPxZCNDR803N/GLBa887CUvBTOj9zwkkfNZwE7a4sf0mmZVv/69YCfYkPUHe2KHuZvBM/8lDHcXeCFw+BeF22hPLA/HwrwCAX+nxwZ49ole/1UGds6DGlw3DOxK+3G/48emED3mt44RcDHfITFCCr6aThgwX55tU2OigG99c9OJ9lnl6a1455oY2WRpRSTRxdTX2SA1lCykqtqXgSnv42NMSnqI1C0VxM0dtmD2LvyshYDtAzc+EV/A3rYctfwf
  

---

## References
Akingbade, L. O. (2025). Effective utilization and operation of an online complaint management system for customer satisfaction and low-price supermarkets in Lagos, Nigeria. GVU Journal of Science, Health and Technology, 10(1), 176–180. https://zenodo.org/records/16886481

ChinmayPrakash. (2025). Complaint Tracking and Analytics Dashboard Dataset [Data set]. Kaggle. https://www.kaggle.com/datasets/chinmayprakash12/complaint-tracking-and-analytics-dashboard-dataset

Consumer Financial Protection Bureau. (2025). 2024 Consumer Response Annual Report. https://www.consumerfinance.gov/data-research/research-reports/2024-consumer-response-annual-report/

Itai, M., Ufual, D., & Okorie, U. (2024). Complaint handling strategies and customer advocacy in the Nigerian banking sector. In Customer Advocacy and Complaint Handling in Emerging Markets. Taylor & Francis.

Oracle. (2025). Oracle Database PL/SQL Packages and Types Reference, 19c. https://docs.oracle.com/en/database/oracle/oracle-database/19/arpls/
