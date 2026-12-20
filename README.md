# PostgreSQL User, Role & Privilege Management — Junior DBA Portfolio Lab

<p align="center">
<img src="https://img.shields.io/badge/PostgreSQL-15%2B-336791?logo=postgresql&logoColor=white"><img src="https://img.shields.io/badge/RBAC-Least%20Privilege-green"><img src="https://img.shields.io/badge/Lab-AWS%20EC2%20%7C%20Linux-orange"><img src="https://img.shields.io/badge/Portfolio-Junior%20DBA-blue">
</p>

A practical beginner-friendly PostgreSQL DBA project. Learn how to manage database users and permission groups for a sample Admission Management application: LOGIN vs NOLOGIN, role membership, GRANT/REVOKE, least privilege, read-only/reporting access and proof testing.

This project has a similar easy-to-follow structure to my [PostgreSQL Installation & Configuration project](https://github.com/belanamittal51-dba/PostgreSQL-Installation-Configuration-Verification-on-Linux-Server), but it is a different DBA topic and includes role security tasks.

> **Safety:** Use a disposable lab database only. Never upload passwords, AWS credentials, private keys, production backups or real student/applicant data. Evidence screenshots must be genuine results from your own lab.

## Start here — follow this order

| Step | Open / run | Simple explanation |
|---|---|---|
| 1 | [Project overview](docs/project-overview.md) | What this project is and why a DBA needs it |
| 2 | [Role design & permission matrix](docs/role-design.md) | Which job user gets which access |
| 3 | [Execution guide](docs/execution-guide.md) | Beginner step-by-step instructions |
| 4 | Run [Task 1 SQL](commands/01-admission-role-management.sql) | Creates sample tables, roles, users and grants |
| 5 | Run [Task 2 access review](commands/02-access-review-and-revoke.sql) | Inspect permissions and practice offboarding |
| 6 | [Quick reference](docs/quick-reference.md) | Common commands in one place |
| 7 | [Junior DBA learning & interview path](docs/junior-dba-learning-path.md) | Revise concepts and prepare to explain |
| 8 | [PNG evidence guide](screenshots/evidence/README.md) | Capture your actual task proof screenshots |

## Quick run — Linux / AWS EC2 / MobaXterm

### 1. Create the lab database
In Linux/MobaXterm terminal:
```bash
sudo -iu postgres psql
```
Inside PostgreSQL:
```sql
CREATE DATABASE admission_lab;
\l
\q
```
If the database already exists, skip CREATE DATABASE.

### 2. Run Task 1 SQL from the repository folder
```bash
sudo -iu postgres psql -d admission_lab -v ON_ERROR_STOP=1 -f commands/01-admission-role-management.sql
```
This script creates sample admission tables, NOLOGIN permission groups, LOGIN users, group memberships and grants.

### 3. Set passwords safely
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
Type a strong unique password at each prompt. **Passwords are not included in this GitHub project.**

### 4. Verify the access
```bash
sudo -iu postgres psql -d admission_lab
```
Inside psql:
```sql
\du
\dn+
\dp admission.*
SELECT has_table_privilege('reporting_analyst','admission.students','SELECT');
SELECT has_table_privilege('reporting_analyst','admission.students','INSERT');
\q
```
Expected: analyst SELECT = true; analyst INSERT = false.

### 5. Test as a real reporting user
```bash
psql -U reporting_analyst -d admission_lab -h 127.0.0.1
```
Inside:
```sql
SELECT * FROM admission.students;
INSERT INTO admission.students(full_name,course) VALUES ('Denied Test','SQL');
\q
```
Expected: SELECT succeeds; INSERT is rejected with permission denied. That expected error is evidence that least privilege works. See the execution guide if login/network setup fails.

## What a junior DBA practices
- Create LOGIN users and NOLOGIN permission groups
- Organize access using role membership
- Separate database CONNECT, schema USAGE, table and sequence permissions
- Apply GRANT and REVOKE
- Verify roles with `\\du`, `\\dp` and PostgreSQL catalog queries
- Prove a reporting account can read but cannot write
- Review permissions and practice access removal

## Repository folders

| Folder | What is inside |
|---|---|
| [commands](commands/) | Ordered SQL lab scripts |
| [docs](docs/) | Beginner guide, project overview, role design, permission matrix, commands and interview revision |
| [screenshots/evidence](screenshots/evidence/) | Existing assignment PNGs and instructions to add genuine new proof |
| [notebooks](notebooks/) | Optional learning notebook, if included |

## Resume-ready project description
**PostgreSQL User, Role & Privilege Management DBA Lab:** Practiced role-based access control for a sample admission database on Linux using LOGIN/NOLOGIN roles, role membership, least-privilege GRANT/REVOKE, reporting access and privilege verification. Documented repeatable commands and tested allowed/denied access with psql.

Only claim tasks you personally ran and can explain in an interview.

## Security reminders
- Never give SUPERUSER to routine business/application users.
- Do not run these practice scripts in production.
- Do not store passwords in GitHub, command files, README, screenshots or notebooks.
- Review role ownership/dependencies before dropping a role.

## Official PostgreSQL references
- [Database Roles](https://www.postgresql.org/docs/17/user-manag.html)
- [GRANT](https://www.postgresql.org/docs/17/sql-grant.html) · [REVOKE](https://www.postgresql.org/docs/17/sql-revoke.html)
- [Privileges](https://www.postgresql.org/docs/17/ddl-priv.html) · [Row Security](https://www.postgresql.org/docs/17/ddl-rowsecurity.html)
