# PostgreSQL User, Role, Privilege Management & Security DBA Project

**Portfolio practical | Beginner to intermediate | PostgreSQL 17 | Linux / AWS EC2 | psql + MobaXterm**

[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-17-336791?logo=postgresql&logoColor=white)](https://www.postgresql.org/)
[![Linux](https://img.shields.io/badge/Linux-DBA_Lab-FCC624?logo=linux&logoColor=black)](https://www.kernel.org/)
[![Learning Project](https://img.shields.io/badge/Project-Hands--on-blue)](#project-scope)

A practical PostgreSQL security lab demonstrating how a DBA designs roles, assigns least-privilege access, verifies permissions, and tests expected access boundaries for a fictional admission-management application.

> **Lab only:** Use a disposable database and test accounts. Review scripts before execution. Never run them blindly on production.

## Contents

- [Project goals](#project-goals)
- [Role architecture](#role-architecture)
- [Repository layout](#repository-layout)
- [Lab prerequisites](#lab-prerequisites)
- [Run the practical](#run-the-practical)
- [Verification checklist](#verification-checklist)
- [Security notes](#security-notes)
- [Evidence and portfolio presentation](#evidence-and-portfolio-presentation)
- [Learning outcomes](#learning-outcomes)
- [References](#references)

## Project goals

- Explain PostgreSQL roles, login roles, group roles, membership and inheritance.
- Separate human accounts from shared application/service identities.
- Apply least privilege across database, schema, tables and sequences.
- Practice `GRANT`, `REVOKE`, `ALTER ROLE`, and role membership management.
- Verify effective access using catalog views and real login tests.
- Review authentication configuration and secure lab connectivity.
- Document expected successful and denied operations for a DBA portfolio.

## Role architecture

Scenario: a company runs a PostgreSQL admission application. Group roles define job permissions; individual login roles receive membership in the appropriate groups.

| Group role | Intended access | LOGIN? |
|---|---|---|
| `admission_read` | Read admission records | NO |
| `admission_write` | Read and update permitted admission records | NO |
| `reporting_read` | Read reporting views/data | NO |
| `application_role` | Application's limited database/schema access | NO |
| `dba_operations` | Elevated operational permissions for trusted DBA staff | NO; avoid granting SUPERUSER by default |

| Individual login | Typical membership |
|---|---|
| `dba_user` | `dba_operations` |
| `developer_user` | `admission_read` (plus approved development access only) |
| `app_service` | `application_role` |
| `admission_manager` | `admission_write`, `reporting_read` |
| `admission_exec` | `admission_read` |
| `report_analyst` | `reporting_read` |
| `audit_user` | `admission_read` and approved audit views |

This is a learning example, not a universal production policy. Adjust membership and data scope to documented business requirements. For sensitive fields, consider views, column privileges and Row-Level Security (RLS).

## Repository layout

```text
.
├── README.md
├── commands/
│   ├── 01-role-architecture.sql
│   ├── 02-schema-and-object-grants.sql
│   ├── 03-role-membership-and-revocation.sql
│   └── 04-verification-and-audit.sql
├── docs/
│   ├── project-overview.md
│   ├── role-design.md
│   ├── privilege-matrix.md
│   └── execution-guide.md
└── screenshots/
    └── evidence/
        └── README.md
```

## Lab prerequisites

- Linux host or AWS EC2 test instance (Amazon Linux 2023 or Ubuntu).
- PostgreSQL 15+; examples target PostgreSQL 17.
- SSH client such as MobaXterm and terminal access to the host.
- Administrative PostgreSQL access for setup; separate test logins for validation.
- A lab database named `admission_lab`.

Keep SSH limited to your own trusted IP. Do not expose PostgreSQL to the public internet; use localhost, private networking, VPN, or a tightly restricted trusted source address.

## Run the practical

Connect to your Linux machine and open psql as a PostgreSQL administrator:

```bash
sudo -iu postgres psql
```

Create the disposable lab database:

```sql
CREATE DATABASE admission_lab;
\c admission_lab
```

Run the SQL files in this order from psql (or use `psql -d admission_lab -f filename.sql` as an administrator):

1. `commands/01-role-architecture.sql` — creates group roles, individual logins and demo schema/tables.
2. `commands/02-schema-and-object-grants.sql` — sets schema, table and sequence permissions.
3. `commands/03-role-membership-and-revocation.sql` — illustrates membership and controlled revocation; review before running because it intentionally changes access.
4. `commands/04-verification-and-audit.sql` — catalog queries for role attributes, memberships and privileges.

**Passwords:** scripts intentionally omit passwords. Set them interactively with `\password role_name` in psql, or use your organization's approved secrets process. Do not store real credentials in Git.

## Verification checklist

- [ ] `\du` shows group roles as NOLOGIN and test users as LOGIN.
- [ ] `\l` confirms the lab database exists.
- [ ] `\dn+` and `\dp` show schema and table access.
- [ ] Membership query shows the intended role grants.
- [ ] A reporting user can SELECT approved records but cannot perform unapproved writes.
- [ ] An admission executive can read data but cannot update it.
- [ ] Manager write test succeeds only for permitted operations.
- [ ] A role without privileges receives a permission-denied error for the restricted operation.
- [ ] Revoking a grant or membership removes the intended access.
- [ ] Evidence screenshots contain no passwords, tokens, private IP details beyond what is needed, or personal data.

## Security notes

- Use NOLOGIN group roles and assign permissions to groups, not directly to every user.
- Prefer least privilege and narrow object grants; avoid unnecessary SUPERUSER, CREATEDB, CREATEROLE and replication privileges.
- Role membership behavior depends on PostgreSQL version and membership options; review inheritance and SET/ADMIN options for your version.
- Database privileges do not automatically grant schema or table privileges.
- For new objects, configure default privileges for the object-creating role; default privileges are not global.
- SCRAM password authentication is recommended where supported. Passwords should be rotated and managed securely.
- Use RLS when access must be restricted by row (e.g., users may see only their own admission records); test policies carefully, including table-owner and bypass behavior.
- Never commit cloud credentials, PEM files, passwords, production dumps, or sensitive screenshots.

## Evidence and portfolio presentation

Capture your own live lab output and place it under `screenshots/evidence/`. Suggested evidence:

1. OS and PostgreSQL version; service status.
2. Database connection and lab schema/tables.
3. Role architecture / `\du` output.
4. Privilege matrix and table grants.
5. Successful read-only test with a reporting user.
6. Expected denied write test as an executive or analyst.
7. Manager write test and post-change verification.
8. Membership or grant revocation test.
9. Role audit query results.

Use a short caption per screenshot describing command, expected result and observed result. Never fabricate output.

## Learning outcomes

After completing the lab, you should be able to explain role design, create secure group and login roles, grant and revoke database objects, verify access with catalogs and real logins, and describe common PostgreSQL privilege errors in a DBA interview.

## References

- [PostgreSQL: Database Roles](https://www.postgresql.org/docs/17/user-manag.html)
- [PostgreSQL: GRANT](https://www.postgresql.org/docs/17/sql-grant.html)
- [PostgreSQL: REVOKE](https://www.postgresql.org/docs/17/sql-revoke.html)
- [PostgreSQL: Privileges](https://www.postgresql.org/docs/17/ddl-priv.html)
- [PostgreSQL: Row Security Policies](https://www.postgresql.org/docs/17/ddl-rowsecurity.html)

---
**Maintainer:** belanamittal51-dba | **Project type:** Practical DBA learning and portfolio lab
