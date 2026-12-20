# PostgreSQL User, Role & Privilege Management — Junior DBA Practical Project

<p align="center">
<img src="https://img.shields.io/badge/PostgreSQL-15%2B-336791?logo=postgresql&logoColor=white">
<img src="https://img.shields.io/badge/Linux-AWS%20EC2-orange">
<img src="https://img.shields.io/badge/Security-RBAC%20%7C%20Least%20Privilege-green">
<img src="https://img.shields.io/badge/Level-Junior%20DBA-blue">
</p>

A beginner-friendly, hands-on PostgreSQL security lab. Each task explains **what to do, why it matters, the command/SQL, expected result and evidence to capture**. This is a different DBA topic from my [PostgreSQL Installation & Configuration project](https://github.com/belanamittal51-dba/PostgreSQL-Installation-Configuration-Verification-on-Linux-Server).

> Training database only. Never upload passwords, AWS credentials, private keys, production backups or real applicant/customer data. Screenshots must be genuine results from your own lab.

## Start here — easiest order

1. [12 tasks explained step by step](docs/TASKS-01-TO-12-BEGINNER-GUIDE.md)
2. [Role and permission matrix](docs/ROLE-PERMISSION-MATRIX.md) — who gets which access
3. [Execution guide for Linux / AWS / MobaXterm](docs/EXECUTION-GUIDE.md)
4. Run the [main SQL lab script](commands/01-admission-role-management.sql)
5. Run [permission proof and review queries](commands/02-privilege-proof-and-review.sql)
6. [Troubleshooting](docs/TROUBLESHOOTING.md)
7. [Junior DBA interview revision](docs/JUNIOR-DBA-INTERVIEW-REVISION.md)
8. [PNG evidence screenshot checklist](screenshots/evidence/README.md)

## Quick start — Linux / AWS EC2 / MobaXterm

### 1. Open psql as PostgreSQL administrator
```bash
sudo -iu postgres psql
```

### 2. Create the disposable lab database
```sql
CREATE DATABASE admission_lab;
\l
\q
```
If it already exists, skip the CREATE DATABASE command.

### 3. Run the SQL script from the repository folder
```bash
sudo -iu postgres psql -d admission_lab -v ON_ERROR_STOP=1 -f commands/01-admission-role-management.sql
```
Read the script first. It is intended for a fresh practice lab; reruns may report roles/tables already exist.

### 4. Set login passwords interactively
```bash
sudo -iu postgres psql
\password app_developer
\password app_service
\password admission_manager
\password admission_executive
\password reporting_analyst
\password audit_user
\password dba_operator
\q
```
Enter a strong, unique password at each prompt. Passwords are not included in this repository.

### 5. Run permission proof queries
```bash
sudo -iu postgres psql -d admission_lab -f commands/02-privilege-proof-and-review.sql
```
Expected key result: reporting analyst SELECT is true; INSERT is false.

## The 12 tasks

| # | Practical task | Evidence |
|---|---|---|
| 01 | Design access architecture for DBA, developer, service, manager, executive, analyst and audit | Role diagram + matrix |
| 02 | Create database and admission schema | Database/schema listing |
| 03 | Create NOLOGIN group roles | Role listing |
| 04 | Create individual LOGIN users | Login role listing |
| 05 | Assign users to groups | Membership query |
| 06 | Grant database CONNECT and schema USAGE | Connection proof |
| 07 | Grant table/sequence permissions | Privilege listing |
| 08 | Prove reporting is read-only | SELECT succeeds, INSERT denied |
| 09 | Test business/application access | Allowed/denied tests |
| 10 | REVOKE and restore access | Before/after proof |
| 11 | Audit elevated role attributes | Role audit output |
| 12 | Validate, document and present the project | Evidence checklist |

Full explanations are in the task guide.

## Repository folders

- commands/ — SQL scripts with comments
- docs/ — tasks, execution guide, matrix, troubleshooting and interview notes
- screenshots/evidence/ — checklist and your real PNG proof images
- diagrams/ — role access illustration

## Resume / Naukri project summary

**PostgreSQL User, Role & Privilege Management DBA Practical:** Designed and tested role-based access control for a sample Admission Management database on Linux. Practiced LOGIN/NOLOGIN roles, group membership, least-privilege GRANT/REVOKE, schema/table permissions, read-only reporting access, privilege auditing and psql validation. Documented repeatable commands and captured lab evidence.

Only list skills you personally executed and can explain in an interview.

## Security rules

- Routine developer, manager, analyst and application accounts must not be SUPERUSER.
- Prefer individual logins and NOLOGIN permission groups.
- Never hard-code passwords or upload secrets.
- This is a learning lab, not a production-ready security deployment.
- Review ownership/dependencies before dropping roles or databases.

## Official documentation
- [PostgreSQL 17 Database Roles](https://www.postgresql.org/docs/17/user-manag.html)
- [GRANT](https://www.postgresql.org/docs/17/sql-grant.html) · [REVOKE](https://www.postgresql.org/docs/17/sql-revoke.html)
- [Privileges](https://www.postgresql.org/docs/17/ddl-priv.html) · [Row Security](https://www.postgresql.org/docs/17/ddl-rowsecurity.html)


## Beginner task guide

See [12 practical tasks](docs/TASKS-01-TO-12-BEGINNER-GUIDE.md), [role matrix](docs/ROLE-PERMISSION-MATRIX.md), [execution guide](docs/EXECUTION-GUIDE.md), [troubleshooting](docs/TROUBLESHOOTING.md), [junior DBA interview revision](docs/JUNIOR-DBA-INTERVIEW-REVISION.md) and [genuine PNG evidence checklist](screenshots/evidence/README.md).


## Role architecture visual

Open the [role access diagram](diagrams/postgresql-role-access-diagram.svg) to see LOGIN users, NOLOGIN permission groups, database objects and the least-privilege testing flow. This is a concept illustration—not a screenshot or claim of lab execution.
