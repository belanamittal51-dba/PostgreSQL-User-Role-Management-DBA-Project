# PostgreSQL User / Role / Privilege Management Project

## What is this?
A hands-on PostgreSQL access-control lab for a fictional Admission Management application, designed for beginner and junior DBA learners.

## Why does a DBA do this?
A DBA ensures each account gets only the access needed for its job, that permissions are managed centrally, and that access can be reviewed or removed safely.

## Practical tasks
1. Create a sample database, schema and tables.
2. Separate LOGIN accounts from NOLOGIN permission groups.
3. Assign group membership by job function.
4. Grant database, schema, table and sequence permissions.
5. Verify access using PostgreSQL metadata and actual login tests.
6. Demonstrate read-only restrictions, GRANT/REVOKE and offboarding.
7. Capture real proof screenshots and explain expected results.

## How to run
Follow `docs/execution-guide.md` in order. Main script: `commands/01-admission-role-management.sql`. Access review script: `commands/02-access-review-and-revoke.sql`.

## Resume-ready description
**PostgreSQL User, Role & Privilege Management DBA Lab:** Designed and tested role-based access control for a sample admission database using LOGIN/NOLOGIN roles, role membership, least-privilege grants, reporting access, privilege verification, and GRANT/REVOKE testing on Linux. Documented reproducible commands and evidence.

Only list tasks on your resume that you personally ran and can explain in an interview.
