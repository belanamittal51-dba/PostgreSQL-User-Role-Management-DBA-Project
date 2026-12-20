-- Task 01: group roles and individual login accounts
CREATE ROLE admission_read NOLOGIN;
CREATE ROLE admission_write NOLOGIN;
CREATE ROLE reporting_read NOLOGIN;
CREATE ROLE application_role NOLOGIN;
CREATE ROLE dba_operations NOLOGIN;
CREATE ROLE developer_lab LOGIN;
CREATE ROLE admission_app LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE admission_manager LOGIN;
CREATE ROLE admission_exec LOGIN;
CREATE ROLE reporting_analyst LOGIN;
CREATE ROLE audit_reader LOGIN;
GRANT admission_read TO admission_manager, admission_exec, developer_lab;
GRANT admission_write TO admission_manager, admission_exec;
GRANT reporting_read TO reporting_analyst;
GRANT application_role TO admission_app, developer_lab;
-- Set passwords interactively with psql's \\password command; never store them here.
