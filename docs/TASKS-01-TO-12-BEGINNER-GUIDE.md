# PostgreSQL DBA Role Lab — 12 Beginner Tasks

Use PostgreSQL 15+ on a disposable Linux lab (Ubuntu or Amazon Linux). AWS EC2 and MobaXterm are optional. Use fictional data only.

Every task includes what/why, commands, checks and evidence. Do not skip verification.

## Task 01 — Design role architecture
**What:** Plan accounts for DBA, developer, application service, admission manager, executive, reporting analyst and audit team.
**Why:** Jobs need different access; shared admin logins are unsafe.
Use NOLOGIN group roles for permission bundles and LOGIN roles for people/services. Save your design in the permission matrix and diagram.

## Task 02 — Create a lab database and schema
```sql
CREATE DATABASE admission_lab;
\c admission_lab
CREATE SCHEMA admission AUTHORIZATION postgres;
```
**Check:** \l lists the database; \dn+ lists the schema. Skip creation if the lab database already exists.

## Task 03 — Create NOLOGIN group roles
Run the main SQL script. Role examples:
```sql
CREATE ROLE admission_read NOLOGIN;
CREATE ROLE admission_write NOLOGIN;
CREATE ROLE reporting_read NOLOGIN;
CREATE ROLE application_role NOLOGIN;
CREATE ROLE dba_operations NOLOGIN;
```
**Why:** Group roles hold grants and cannot log in directly.
**Check:** \du shows Cannot login for group roles.

## Task 04 — Create individual LOGIN users
The main script creates the sample users. Example:
```sql
CREATE ROLE reporting_analyst LOGIN;
CREATE ROLE app_developer LOGIN;
```
**Check:** \du shows Login for user roles. Set passwords separately using \password username; never save passwords in Git.

## Task 05 — Grant group membership
```sql
GRANT reporting_read TO reporting_analyst;
GRANT admission_read TO admission_manager;
```
The script includes the sample memberships.
**Check:**
```sql
SELECT member.rolname AS login_user, parent.rolname AS group_role
FROM pg_auth_members m
JOIN pg_roles parent ON parent.oid=m.roleid
JOIN pg_roles member ON member.oid=m.member
ORDER BY 1,2;
```

## Task 06 — Grant database CONNECT and schema USAGE
```sql
GRANT CONNECT ON DATABASE admission_lab TO admission_read, admission_write, reporting_read, application_role;
GRANT USAGE ON SCHEMA admission TO admission_read, admission_write, reporting_read, application_role;
```
**Why:** Database connection, schema visibility and table access are separate privilege layers.
**Check:** Connect as a reporting user and run SELECT current_user, current_database();

## Task 07 — Grant table and sequence privileges
```sql
GRANT SELECT ON ALL TABLES IN SCHEMA admission TO admission_read, reporting_read;
GRANT INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA admission TO admission_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA admission TO admission_write, application_role;
```
**Check:** \dp admission.* and has_table_privilege queries. Future tables need default privileges set by their owner.

## Task 08 — Prove reporting is read-only
```sql
SELECT has_table_privilege('reporting_analyst','admission.students','SELECT') AS can_read,
       has_table_privilege('reporting_analyst','admission.students','INSERT') AS can_insert;
```
Expected: can_read true, can_insert false. Then log in as analyst: SELECT should succeed; INSERT should fail. The denial is expected security proof.

## Task 09 — Test business and application access
Use the matrix. Log in as each sample role and test one allowed and one denied operation.
**Why:** A GRANT script is not enough; validate using the actual user.
**Proof:** Save output showing account, test and result. Hide secrets and private host details.

## Task 10 — REVOKE access and offboard a user
```sql
REVOKE reporting_read FROM reporting_analyst;
```
Check membership and privileges. Restore for continued practice:
```sql
GRANT reporting_read TO reporting_analyst;
```
REVOKE membership does not remove unrelated direct grants.

## Task 11 — Audit elevated role attributes
```sql
SELECT rolname, rolcanlogin, rolsuper, rolcreaterole, rolcreatedb, rolreplication, rolbypassrls
FROM pg_roles ORDER BY rolname;
```
Review unnecessary SUPERUSER, CREATEDB, CREATEROLE, REPLICATION and BYPASSRLS. Only approved administration accounts should have elevated flags.

## Task 12 — Verify, capture evidence and present
- Run commands/02-privilege-proof-and-review.sql.
- Capture real PNG screenshots listed in screenshots/evidence/README.md.
- Mark tasks complete only after running them.
- Be ready to explain role vs user, LOGIN vs NOLOGIN, GRANT vs REVOKE, least privilege and why analyst INSERT is denied.

## Optional cleanup — destructive
Only for your disposable lab, from another database:
```sql
DROP DATABASE admission_lab;
```
Never run cleanup against production.
