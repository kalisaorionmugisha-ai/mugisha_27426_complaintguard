# PL/SQL Design Decisions

## 1. Business Problems and Database Logic
* **`sp_log_complaint`**: Solves the problem of manual intake and deadline calculation. It lives in the database to guarantee that no matter what front-end (APEX, Streamlit) is used, the regulatory deadline is calculated accurately using the `fn_calculate_deadline` function.
* **`sp_close_complaint`**: Solves the problem of closing complaints without proof of resolution. It lives in the database so malicious or careless applications cannot bypass the rule.
* **`fn_calculate_deadline`**: Solves the math problem of finding the exact due date based on product category. It is in the DB so it can be reused across procedures and triggers.

## 2. Adapting to Column Changes
We use `%TYPE` and `%ROWTYPE` where possible (e.g., `v_status complaints.status%TYPE;`). If the size of a column in the table changes (e.g., `status` goes from `VARCHAR2(20)` to `VARCHAR2(50)`), the PL/SQL code will automatically adapt without needing recompilation.

## 3. Hardcoded Values
Values like the `3` in "within 3 days of deadline" are hardcoded but documented. In a production environment, these would be stored in a `SYSTEM_SETTINGS` table and fetched dynamically to avoid code changes.

## 4. Exception Handling
We use custom exceptions (`e_no_resolution_recorded`) to catch business logic failures. Oracle errors like `NO_DATA_FOUND` or `DUP_VAL_ON_INDEX` are caught and translated into user-friendly messages (e.g., "Error: This complaint ID does not exist").

## 5. COMMIT Location
The `COMMIT` should happen in the calling program (e.g., the APEX page process), not inside the stored procedures. This allows the application to group multiple operations into a single transaction and roll back if any step fails.

## 6. Window Functions
* `RANK()` helps identify the worst-performing companies by unresolved complaint count.
* `LAG()` compares this month's complaint volume to last month's to show trends.

## 7. Compilation Proof
We will query `USER_OBJECTS` where `status = 'INVALID'` to prove there are no compilation errors.

## 8. Naming Convention
* Variables: `v_` (e.g., `v_deadline`)
* Parameters: `p_` (e.g., `p_complaint_id`)
* Exceptions: `e_` (e.g., `e_no_resolution`)
