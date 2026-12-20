# Junior PostgreSQL DBA — Role Management Interview Revision

## What is a PostgreSQL role?
An identity that can own objects and receive privileges. PostgreSQL uses the same role system for users and groups.

## LOGIN vs NOLOGIN
- LOGIN: can authenticate and open a database session.
- NOLOGIN: cannot sign in; commonly used to bundle group permissions.

## Why use group roles?
Grant permissions to a reusable group, then add/remove login users. It simplifies onboarding, offboarding and access reviews.

## Least privilege
Give each login only the permissions required for its job—no unnecessary writes, admin attributes or superuser access.

## GRANT vs REVOKE
GRANT adds a privilege or membership. REVOKE removes it. Always verify the change.

## Why are CONNECT, schema USAGE and table grants separate?
A user may need database CONNECT, schema USAGE and table SELECT/INSERT privileges. One layer does not automatically grant all the others.

## List roles and review attributes
```sql
\du
SELECT rolname, rolcanlogin, rolsuper, rolcreatedb, rolcreaterole FROM pg_roles;
```

## Inspect table privileges
```sql
\dp admission.*
SELECT has_table_privilege('reporting_analyst','admission.students','SELECT');
```

## Prove reporting is read-only
Run SELECT as analyst and confirm it succeeds. Try INSERT and confirm PostgreSQL rejects it. Check privilege function returns true for SELECT and false for INSERT.

## Should developer or app user be SUPERUSER?
No. SUPERUSER bypasses ordinary permission checks. Use narrow grants.

## What is role membership?
GRANT reporting_read TO reporting_analyst makes the analyst a member of the reporting permission group.

## What evidence should a DBA retain?
Task name, date, commands, expected/actual result and genuine screenshot/log, with secrets removed.
