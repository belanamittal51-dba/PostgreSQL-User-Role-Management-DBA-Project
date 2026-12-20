-- Task 02: inspect role attributes and membership
SELECT rolname, rolcanlogin, rolsuper, rolcreatedb, rolcreaterole, rolreplication FROM pg_roles ORDER BY rolname;
SELECT parent.rolname AS group_role, member.rolname AS login_role FROM pg_auth_members m JOIN pg_roles parent ON parent.oid=m.roleid JOIN pg_roles member ON member.oid=m.member ORDER BY 1,2;
ALTER ROLE admission_app NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION;
