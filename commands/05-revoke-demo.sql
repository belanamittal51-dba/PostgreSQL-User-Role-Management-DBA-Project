-- OPTIONAL offboarding exercise. Review before running.
REVOKE reporting_read FROM reporting_analyst;
ALTER ROLE reporting_analyst NOLOGIN;
-- Verify using 04-verify-access.sql. Restore lab access if needed:
-- ALTER ROLE reporting_analyst LOGIN;
-- GRANT reporting_read TO reporting_analyst;
