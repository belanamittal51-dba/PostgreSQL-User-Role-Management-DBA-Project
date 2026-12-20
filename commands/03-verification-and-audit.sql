-- Task 03: Verification, access review and basic security audit
-- Run in psql as an administrator connected to admission_lab.

-- 1. Role attributes: confirm ordinary logins are not superusers.
SELECT rolname, rolcanlogin, rolsuper, rolcreatedb, rolcreaterole,
       rolreplication, rolbypassrls, rolconnlimit
FROM pg_roles
WHERE rolname IN ('app_service','app_developer','admission_mgr','admission_exec',
                  'reporting_analyst','audit_user','dba_operator',
                  'admission_read','admission_write','reporting_read',
                  'application_role','dba_operations')
ORDER BY rolname;

-- 2. Role membership (group -> member relationships).
SELECT granted.rolname AS granted_role, member.rolname AS member_role
FROM pg_auth_members m
JOIN pg_roles granted ON granted.oid = m.roleid
JOIN pg_roles member ON member.oid = m.member
WHERE granted.rolname LIKE 'admission_%'
   OR granted.rolname IN ('reporting_read','application_role','dba_operations','audit_read')
ORDER BY granted.rolname, member.rolname;

-- 3. Effective privileges for sample identities.
SELECT has_database_privilege('app_service','admission_lab','CONNECT') AS app_connect,
       has_schema_privilege('app_service','admission','USAGE') AS app_schema_usage,
       has_table_privilege('app_service','admission.applicant','SELECT') AS app_can_select,
       has_table_privilege('app_service','admission.applicant','INSERT') AS app_can_insert,
       has_table_privilege('reporting_analyst','admission.applicant','SELECT') AS analyst_can_select,
       has_table_privilege('reporting_analyst','admission.applicant','UPDATE') AS analyst_can_update;

-- 4. Objects, owners, and ACLs.
SELECT n.nspname AS schema_name, c.relname AS object_name,
       pg_get_userbyid(c.relowner) AS owner, c.relkind
FROM pg_class c
JOIN pg_namespace n ON n.oid = c.relnamespace
WHERE n.nspname = 'admission'
ORDER BY c.relname;

SELECT grantee, table_schema, table_name, privilege_type, is_grantable
FROM information_schema.table_privileges
WHERE table_schema = 'admission'
ORDER BY table_name, grantee, privilege_type;

-- 5. Session monitoring (requires suitable visibility permissions).
SELECT pid, usename, application_name, client_addr, state,
       backend_start, query_start
FROM pg_stat_activity
WHERE datname = current_database()
ORDER BY backend_start;

-- 6. Authentication-file syntax errors (available on supported PostgreSQL versions).
SELECT line_number, type, database, user_name, address, auth_method, error
FROM pg_hba_file_rules
WHERE error IS NOT NULL;

-- 7. Find unexpected powerful logins.
SELECT rolname, rolsuper, rolcreatedb, rolcreaterole, rolreplication, rolbypassrls
FROM pg_roles
WHERE rolcanlogin
  AND (rolsuper OR rolcreatedb OR rolcreaterole OR rolreplication OR rolbypassrls)
ORDER BY rolname;
