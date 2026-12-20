-- Run as admin in admission_lab.
\du
\dn+
\dp admissions.*
SELECT member.rolname AS login_role, grp.rolname AS group_role
FROM pg_auth_members m JOIN pg_roles grp ON grp.oid=m.roleid JOIN pg_roles member ON member.oid=m.member
WHERE member.rolname IN ('dba_operator','app_developer','app_service','admission_manager','admission_executive','reporting_analyst','audit_user')
ORDER BY 1,2;
SELECT rolname,rolsuper,rolcreatedb,rolcreaterole,rolreplication,rolbypassrls
FROM pg_roles WHERE rolname IN ('dba_operator','app_developer','app_service','admission_manager','admission_executive','reporting_analyst','audit_user');
SELECT has_database_privilege('admission_executive','admission_lab','CONNECT') AS connect,
 has_schema_privilege('admission_executive','admissions','USAGE') AS schema_usage,
 has_table_privilege('admission_executive','admissions.applications','SELECT') AS can_select,
 has_table_privilege('admission_executive','admissions.applications','INSERT') AS can_insert;
-- Expected: connect, schema_usage, can_select true; can_insert false.
