-- Run in admission_lab as owner/admin.
GRANT CONNECT ON DATABASE admission_lab TO dba_operations, admission_read, admission_write, application_role, reporting_read, audit_read;
GRANT USAGE ON SCHEMA admissions TO admission_read, admission_write, application_role, reporting_read, audit_read, dba_operations;
GRANT SELECT ON ALL TABLES IN SCHEMA admissions TO admission_read, reporting_read, audit_read;
GRANT SELECT, INSERT, UPDATE ON admissions.applications TO admission_write, application_role;
GRANT SELECT ON admissions.departments TO application_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA admissions TO admission_write, application_role;
ALTER DEFAULT PRIVILEGES IN SCHEMA admissions GRANT SELECT ON TABLES TO admission_read, reporting_read, audit_read;
ALTER DEFAULT PRIVILEGES IN SCHEMA admissions GRANT SELECT, INSERT, UPDATE ON TABLES TO admission_write, application_role;
ALTER DEFAULT PRIVILEGES IN SCHEMA admissions GRANT USAGE, SELECT ON SEQUENCES TO admission_write, application_role;
