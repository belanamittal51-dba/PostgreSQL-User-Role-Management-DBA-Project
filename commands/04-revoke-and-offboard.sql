-- Task 04: Revoke access and offboard a lab user.
-- Review the target login and dependencies before running these examples.
-- REVOKE group membership removes access inherited through that group.
REVOKE admission_write FROM admission_mgr;
-- Restore later if required:
-- GRANT admission_write TO admission_mgr;

-- Revoke a specific table permission (does not cancel a broader grant from another role).
REVOKE INSERT, UPDATE ON admission.applicant FROM application_role;

-- Disable login during an incident or offboarding; existing sessions may remain open.
ALTER ROLE reporting_analyst NOLOGIN;

-- Terminate only sessions belonging to this account in the current database.
-- Run as an authorized administrator; review results before executing.
SELECT pg_terminate_backend(pid)
FROM pg_stat_activity
WHERE usename = 'reporting_analyst'
  AND datname = current_database()
  AND pid <> pg_backend_pid();

-- Drop user only after transferring/dropping owned objects and revoking dependencies.
-- Example sequence (run only after dependency checks):
-- REASSIGN OWNED BY reporting_analyst TO postgres;
-- DROP OWNED BY reporting_analyst;
-- DROP ROLE reporting_analyst;

-- Important: REVOKE from one role does not cancel privileges granted directly
-- or through other memberships. Re-run commands/03-verification-and-audit.sql.
