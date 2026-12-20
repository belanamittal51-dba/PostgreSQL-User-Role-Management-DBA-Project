-- Task 12: Final DBA proof and role review
-- Run as PostgreSQL administrator while connected to admission_lab.
\set ON_ERROR_STOP on

\echo '1. Confirm current session'
SELECT current_user, session_user, current_database();

\echo '2. List login and group roles'
\du

\echo '3. List admission schema and objects'
\dn+
\dt admission.*

\echo '4. List table privileges'
\dp admission.*

\echo '5. Verify analyst is read-only (expected SELECT=true, INSERT=false)'
SELECT has_table_privilege('reporting_analyst','admission.students','SELECT') AS analyst_can_select,
       has_table_privilege('reporting_analyst','admission.students','INSERT') AS analyst_can_insert,
       has_table_privilege('reporting_analyst','admission.students','UPDATE') AS analyst_can_update,
       has_table_privilege('reporting_analyst','admission.students','DELETE') AS analyst_can_delete;

\echo '6. Verify other sample access'
SELECT has_table_privilege('admission_manager','admission.students','SELECT') AS manager_can_select,
       has_table_privilege('admission_manager','admission.students','UPDATE') AS manager_can_update,
       has_table_privilege('app_service','admission.students','INSERT') AS service_can_insert;

\echo '7. Review risky role attributes'
SELECT rolname, rolcanlogin, rolsuper, rolcreatedb, rolcreaterole, rolreplication, rolbypassrls
FROM pg_roles
WHERE rolname IN ('app_developer','app_service','admission_manager','admission_executive',
                  'reporting_analyst','audit_user','dba_operator',
                  'admission_read','admission_write','reporting_read','application_role','audit_read','dba_operations')
ORDER BY rolname;

\echo '8. Membership mapping'
SELECT member.rolname AS login_user, parent.rolname AS granted_group
FROM pg_auth_members m
JOIN pg_roles parent ON parent.oid=m.roleid
JOIN pg_roles member ON member.oid=m.member
WHERE member.rolname IN ('app_developer','app_service','admission_manager','admission_executive',
                         'reporting_analyst','audit_user','dba_operator')
ORDER BY 1,2;

-- Expected: analyst SELECT true, INSERT/UPDATE/DELETE false.
-- Also connect as reporting_analyst and manually test SELECT success + INSERT denied.
-- Never paste passwords into this file or upload real applicant data.
