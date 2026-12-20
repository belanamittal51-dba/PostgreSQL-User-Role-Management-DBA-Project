-- Task 03: run database grant first, then connect to admission_db for schema/table grants
GRANT CONNECT ON DATABASE admission_db TO admission_read, admission_write, reporting_read, application_role;
-- In admission_db:
GRANT USAGE ON SCHEMA public TO admission_read, admission_write, reporting_read, application_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO admission_read, reporting_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO admission_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admission_write, application_role;
