# ComplaintGuard Innovation: Live Compliance Dashboard

## What it does
This is a Python-based Streamlit dashboard that connects directly to the Oracle PDB `b_27426_mugisha_complaintguard_db`. It allows a Compliance Manager to monitor complaints in real-time without needing to write SQL. 
It provides KPIs on total complaints, shows which companies have the most complaints, and displays a list of complaints that are approaching their deadline.

## Tools Used
*   **Python 3.x**
*   **Streamlit** (for the web interface)
*   **python-oracledb** (for the database connection)

## How to Connect and Run
1. Ensure you have Python installed.
2. Install the required libraries:
   ```bash
   pip install streamlit oracledb pandas
