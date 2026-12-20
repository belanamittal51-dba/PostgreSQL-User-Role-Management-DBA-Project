-- Task 05: Access test and privilege proof (run as admin in admission_lab)
-- These queries check effective privileges. A true result means the action is
-- allowed by current grants; it does not prove the account can authenticate.

SELECT current_database(), current_user;

SELECT
  has_database_privilege('admission_exec','admission_lab','CONNECT') AS executive_connect,
  has_schema_privilege('admission_exec','admission','USAGE') AS executive_schema_usage,
  has_table_privilege('admission_exec','admission.applicant','SELECT') AS executive_select,
  has_table_privilege('admission_exec','admission.applicant','INSERT') AS executive_insert,
  has_table_privilege('admission_exec','admission.applicant','UPDATE') AS executive_update;

SELECT
  has_database_privilege('reporting_analyst','admission_lab','CONNECT') AS analyst_connect,
  has_table_privilege('reporting_analyst','admission.applicant','SELECT') AS analyst_select,
  has_table_privilege('reporting_analyst','admission.applicant','UPDATE') AS analyst_update;

-- Connect using a non-admin user and execute:
-- SELECT applicant_id, program, application_status FROM admission.applicant;
-- Then try a write the user should not be allowed to perform:
-- UPDATE admission.applicant SET application_status = 'APPROVED' WHERE applicant_id = 1;
-- Capture the expected permission-denied result as genuine evidence.
-- Never use the administrator account to demonstrate a denied action.
